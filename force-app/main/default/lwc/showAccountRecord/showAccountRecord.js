import { LightningElement,wire } from 'lwc';
import get_Account from '@salesforce/apex/TestTask.getAccountRecord';
import delete_Account from '@salesforce/apex/TestTask.deleteAccount';
import create_Account from '@salesforce/apex/TestTask.createAccount';

const columns = [
    { label: 'Id', fieldName: 'Id' },
    { label: 'Account Name', fieldName: 'Name', type: 'text' },
    {
        type:'button',
        typeAttributes:{
            label:'Delete',
            name:'delete',
            title:'Delete',
            disabled:{fieldName:'disableDelete'},
        }
    }
];
export default class ShowAccountRecord extends LightningElement {

    accData = [];
    columns = columns;

    connectedCallback() {
        this.loadAccounts();
    }
     loadAccounts(){
        get_Account()
         .then(result =>{
            this.accData = result.map((row,index,array)=>({
                ...row,
                disableDelete:array.length===1
            }));
         }).catch(error=>{
            console.error(error);
         })
     }

      handleRowAction(event){
        const actionName = event.detail.action.name;
        const row = event.detail.row;
        console.log('>>>>>>row',row);
        if(actionName ==='delete'){
            this.handleDelete(row.Id);
        }
      }

      handleDelete(accId){
        console.log('>>>>>>',accId);
        delete_Account({accId:accId})
            .then(()=>{
                this.loadAccounts();
            })
            .catch(error=>{
                 console.error(error);
            });
      }

      handleAdd(){
        create_Account()
            .then(()=>{
                this.loadAccounts();
            })
            .catch(error=>{
                console.log(error);
            })
      }
}