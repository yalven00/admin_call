<?php
/**
 * @var \App\Models\User[] $users
 */
?>
<document type="freeswitch/xml">
    <section name="directory">
        <domain name="freeswitch.shvetsov.tech">
            <params>
                <param name="dial-string" value="{presence_id=${dialed_user}@${dialed_domain}}${sofia_contact(${dialed_user}@${dialed_domain})}"/>
            </params>
            <groups>
                <group name="default">
                    <users>
                        <?php
                        foreach($users as $user) {
                        ?>
                        <user id="<?= $user->sip->number; ?>">
                            <params>
                                <param name="password" value="<?= $user->sip->password; ?>"/>
                            </params>
                            <variables>
                                <variable name="accountcode" value="<?= $user->sip->number; ?>"/>
                                <variable name="user_context" value="public"/>
                                <variable name="effective_caller_id_name" value="<?= $user->getNameSurname(); ?>"/>
                                <variable name="effective_caller_id_number" value="<?= $user->sip->number; ?>"/>
                                <variable name="outbound_caller_id_name" value="<?= $user->getNameSurname(); ?>"/>
                                <variable name="outbound_caller_id_number" value="<?= $user->sip->number; ?>"/>
                            </variables>
                        </user>
                        <?php } ?>
                    </users>
                </group>
            </groups>
        </domain>
    </section>
</document>
