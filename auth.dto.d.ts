export declare class RegisterDto {
    name: string;
    email: string;
    password: string;
    role: 'CLINIC' | 'PATHOLOGIST';
    clinicName?: string;
    cnpj?: string;
    crmv?: string;
}
export declare class LoginDto {
    email: string;
    password: string;
}
