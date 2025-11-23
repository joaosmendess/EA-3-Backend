from django.core.management.base import BaseCommand
from usuarios.models import Usuario


class Command(BaseCommand):
    help = 'Popula o banco de dados com os usuários do Passo 2'

    def handle(self, *args, **options):
        usuarios_data = [
            {'nome': 'Carlos', 'email': 'carlos@email.com'},
            {'nome': 'João', 'email': 'joão@email.com'},
        ]

        for usuario_data in usuarios_data:
            usuario, created = Usuario.objects.get_or_create(
                email=usuario_data['email'],
                defaults={'nome': usuario_data['nome']}
            )
            if created:
                self.stdout.write(
                    self.style.SUCCESS(f'Usuário {usuario.nome} criado com sucesso!')
                )
            else:
                self.stdout.write(
                    self.style.WARNING(f'Usuário {usuario.nome} já existe.')
                )

