Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4B4606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 18:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Hqn+076F;
	dkim=pass (2048-bit key, unprotected) header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ayQshYQY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A1F540585;
	Wed, 30 Dec 2026 18:13:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g-yxZ9gQiKeD; Wed, 30 Dec 2026 18:13:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 73C6E4054E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798654438;
	b=S6Znsz02x574g946lZ3HR/DIhnepE3QODnftW/KpN3SUxVLwpWKd7p3JhXswAXSIktQY
	 KlgiAWgovpET3ILHDDBYyn7DFvDEXFT+HDxHQnWnS//mumGxCHUE8pRNPT1UtwXh9zAJb
	 tk2W1sU7ew5KO658h/42G6DUgEUm9RNucB3NwxpPHQef8psxJ3Nra6MRb/qY7ooJqeju/
	 FlpBkXuMuIlgHqzQSnVXnTgn8qmdVm4XLykHTg/zJowbDUPauR2AbQu7dsPUPhwBKSy59
	 ObI8xNIutKW3IgFztHlkcZ+dfDS3wr1SfXilphh8e/qZFuZih/hGMpKDrJFeFfYUC8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798654438;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7xnofec7gSX0cnce0CpvsykkBDZIYI1DPJVgwteMpgE=;
	b=TG1Kis5rgblwEJCZvPFdmOf7xlsXGU6h2+P7oe4172SCPmP8rZObheMTnd4B0/2H4iW+
	 vjANpXu/sqGcdIXrAzdjZ7gagc4WEHWvWjFGf6d1tFe2zduETKe/dJGRuqh40c0kGaBFV
	 NXIYaVp3V/kK2CIcWmZ0pKuNXEb5d2fU87hNq3YWycqtS4nvkl+57G96FBOL97sE/h/xl
	 0IqNO5QK8uhJAfvOc3cjRZCArVeRCuDgR5jSjmWfWuwFUV/SNfD3iw6wzpMBq0MtsMCfd
	 pzhwiPRLp7LKs6kQ+IwAtgXb+7dV6x2xdL2gsl0MWGGWypSfl/UTOmiM29bh7VEmfww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798654438;
	bh=7xnofec7gSX0cnce0CpvsykkBDZIYI1DPJVgwteMpgE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Hqn+076FaKy+ouYotYZ9gcyCwwBtG3+zH0xpKPJCt9uHftbxjAIUQypqAOoJYd/jp
	 Tgakghi+or3hYM6eLq81s7FlpEWL1QZFNWzBgJo+ZJuDAtDxkv+/tgCAT8ZGkNzbZv
	 +BD6m0rNvRFntzeBGBD/IKiwk2sFNIpRHSB2832q+WPdnjLFLuf7a30PpuwKlVhyIa
	 nWbO9Qx8u21lQlO5ps/+TsSBmfItiTfgqIZwlGswoWdesCpdkjVi9qSTL15RzY9Gvn
	 9wV7TKWTFo5b8ZWDtEoKFz/7v8ttFNzE3dyxTrSqw/K2iUOv2ITpCTZ/GkylnBdT1v
	 FWr46RLjOm7pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73C6E4054E;
	Wed, 30 Dec 2026 18:13:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B53B9D7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:13:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A63804007C
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:13:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4GdbiQ0rMoMU for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 18:13:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6550C40079
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112c"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112c; helo=mail-yw1-x112c.google.com;
 envelope-from=sergio.prado@e-labworks.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=fail (p=none dis=none)
 header.from=e-labworks.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=e-labworks-com.20260707.gappssmtp.com
 header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=ayQshYQY
Received: from mail-yw1-x112c.google.com (mail-yw1-x112c.google.com
 [IPv6:2607:f8b0:4864:20::112c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6550C40079
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:13:55 +0000 (UTC)
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b921bd4c31so62660067b3.2
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798654435; x=1799259235;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7xnofec7gSX0cnce0CpvsykkBDZIYI1DPJVgwteMpgE=;
 b=ayQshYQYEplkm2RmUOkgb0D74tL3btAbk7ob7UJIiJpA0Tjd43H5aBF3bYNNBzVzBd
 3wBx13Mp8aZ/8XR3r08iIjM2Mse+02ejBL8KhnQSjRmm4vbF6F9AsZorJ1HqhrxpP5LC
 O746nTlwVJd66v4WTGZwxvj1OeZkdiHuzkuij4nIyyekLH4k9uRq3n20LzxBeG4KbM3G
 2ceMTMVmI3G1C0RnRmAmKDNv9S5IG+9kj3NeA6AJ6VbN3XW+YLM1cfi+6upFRuMABBkW
 C7uaK5FwD6vYgJXniGPFuXRXRAPfmjbOQrjJNrXeNQaihYKSEG3TyUB8qNLmdl1hrazH
 Vv7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798654435; x=1799259235;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7xnofec7gSX0cnce0CpvsykkBDZIYI1DPJVgwteMpgE=;
 b=X09L0sQasnJS9ZxOYPDSahc7TlgSApI4GtiUfB6i+6giDKwVHxFTwQxZk+ADYoPkcE
 5tA1vkK4BpN1dpIso+DdwqKLMB4GkCNU5TOZV8N+hYBbxzZlKr1i8+eF7dyyRDv0qk93
 bTHePpbEIv+lQj6vYv2vxK5PgnonIyYqVCeEjiCht1PgLNt8qIWN14kDI9h0A4XLh7DO
 sN8Xu5uPtV0M0FuQfAH9KDg1ooYeoy4foT06cfWDd9QnikbsuyTrl03VC2IKLZmZR6xF
 ZESUXCCTR6+f2l0QHVqOrCVa7YRDSmeATWXyehpPxrBoRxmi8Dn6WO8hOdu/rTnxnwyR
 iTRg==
X-Gm-Message-State: AB4q+uGv2u05K0ICKYBOc4s6DMtK+9Evc+MVjnPJV8CyLP12saJxjAZ/
 +KtSiYAg3isttgSuB8U3cMhg9twpG73TsT/N4XYcINWrs6hozZQM+G1ZvXKCO0pAFC5dH7sX3C6
 vRpIHbhyps1qVaVTfNTJK47B+eAMnmqRyMQkQ4/b6jg==
X-Gm-Gg: AZFdTZcySufeGB9KCfJ4p4atA0Zjj+vFCVljrIEx8oVSiRaJ8aNuNH7wM4WC2s5k+Rr
 gQuROaNBk9g29ePyi3Msnv9JoTciFUcG8aKJqzaqwwSE/wQzHMKfADaF8DHdu5EunUvu0ksutbu
 GDbo+7O9kV62UCTh+uNYvknKYptdBN0T5AA8A+Yw2Pa2+VpO4ix0fXOR5GH8Zxyy8MBdt5hU1Zo
 K+d+ctuMF1mV5IE8uzX0ZWCgvp5pVad46Dx13GihH9D/QACP+i8DaKNx5NCuJn0lgrt361T/7f0
 q8JDHauBycnyY7wF19J2SbJd7b6aGQrLJC+9RBapruZwptAflWYJFEheHC+s3QFlMfRalPz1rJV
 IwA2EdAAECv8O3JLKnsOCKJyNDU3kcpHTFsx7aAnrmRrm/zxSPSOXsRX3KHtIAdRuePQnTnS9LV
 RYMOvRjO8LENnqAA9Ns/tKU2Ywf+nizgdnaGf1AKoPgdGmdv3rpOk=
X-Received: by 2002:a05:690c:e1ce:10b0:8b8:fd41:7420 with SMTP id
 00721157ae682-8b919261df1mr66210757b3.22.1798654434589; Wed, 30 Dec 2026
 10:13:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260728113535.128601-1-sergio.prado@e-labworks.com>
 <20260728113535.128601-3-sergio.prado@e-labworks.com>
 <37acffe6-ecce-4955-8c32-c5879881a927@cherry.de>
In-Reply-To: <37acffe6-ecce-4955-8c32-c5879881a927@cherry.de>
From: Sergio Prado <sergio.prado@e-labworks.com>
Date: Wed, 30 Dec 2026 15:13:38 -0300
X-Gm-Features: Aa3M54qubq67C417VNJOojyXDQcyVCQ2dCa1vVYRR65PIRRCKqsU99Gw-X2L5O0
Message-ID: <CANu7NGsMqsTtf3wa1skERyoSp4QLuwPmcMu3X+qQPu0XNnvH1g@mail.gmail.com>
Subject: Re: [PATCH v6 2/5] binman: x509_cert: document PKCS#11 URI support in
 keyfile
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 trini@konsulko.com, 
 alpernebiyasak@gmail.com, marek.vasut+renesas@mailbox.org, 
 ilias.apalodimas@linaro.org, pbrobinson@gmail.com, sughosh.ganu@arm.com, 
 wolfgang.wallner@at.abb.com, xypron.glpk@gmx.de, jj251510319013@gmail.com, 
 Wojciech.Dubowik@mt.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

Em qui., 19 de nov. de 2026 =C3=A0s 12:55, Quentin Schulz
<quentin.schulz@cherry.de> escreveu:
>
> Hi Sergio,
>
> Apologies for the long delay, your series arrived when I was leaving for
> several weeks, and your ping reached my inbox while I was traveling for
> 2 weeks without laptop access and it sat in the middle of the multiple
> thousands of unread mails I have since received...

No problem, and thanks for the thorough review!

> > +This requires OpenSSL 3.x; OpenSSL 1.x is not supported. Two forms of =
URI can
> > +be used:
> > +
> > +1. Provider path (recommended). This needs the pkcs11 provider, e.g. t=
he
> > +   ``pkcs11-provider`` package on Debian and Ubuntu::
> > +
> > +       pkcs11:token=3Dmytoken;object=3Dmykey;type=3Dprivate
> > +
>
> suggestion: move the requirement after the example

Agreed, I will use your text in v7, and do the same for the engine form.

> > +        data =3D self._DoReadFileDtb('security/x509_cert_keyfile.dts',
> > +                                   entry_args=3Dentry_args)[0]
> > +        self.assertEqual(U_BOOT_DATA, data[-4:])
>
> issue: too brittle
>
> This depends on U_BOOT_DATA being 4B, which it is, but there's no
> guarantee it'll stay this way. Can you please replace -4 with
> -len(U_BOOT_DATA)? It also makes it explicit what kind of check we're
> doing here.

Sure, I will change it in the whole series.

> > +        # '-provider pkcs11' asks OpenSSL to load the named provider, =
so this
> > +        # succeeds only when the provider module is installed, whateve=
r
> > +        # OPENSSL_CONF happens to point at
> > +        result =3D openssl.run_cmd_result('list', '-providers', '-prov=
ider',
> > +                                        'pkcs11', raise_on_error=3DFal=
se)
>
> suggestion: make pkcs11 an argument to CheckPkcs11Provider

Will do.

> > +        # rsa2048.key is already a PKCS#8 PEM, which is what
> > +        # 'softhsm2-util --import' requires
> > +        private_key =3D self.TestFile('fit/rsa2048.key')
> > +        with unittest.mock.patch.dict('os.environ', env):
> > +            softhsm2_util.run_cmd('--init-token', '--free', '--label',=
 token,
> > +                                  '--pin', pin, '--so-pin', '000000')
> > +            softhsm2_util.run_cmd('--import', private_key, '--token', =
token,
> > +                                  '--label', key_label, '--id', '01',
> > +                                  '--pin', pin)
> > +        return env
> > +
>
> praise: nice factoring out!
>
> question: should we delete the private key?

Good point. In v7 I will generate a random key, import it into the
token and delete the file before signing.

> This should allow us to catch mistakes we could make in the future where
> the private key file is used instead of the pkcs11. It's also what we do
> with testFitSignPKCS11Simple and testFitSignPKCS11Object already. I'm
> not sure we can technically delete the key without side effects, as it's
> part of the input directory, but we could generate one randomly.
>
> thought: reuse this for existing tests

I saw that your provider RFC adds _SetupSoftHSM() and converts the existing
tests. I will use the same name and arguments in v7 and leave the existing
tests to your series, so that whichever goes in second is easy to rebase.
Does that work for you?

> question: did you forget to add a test for pkcs11 engine?
> You said in the cover letter you tested it, so was wondering if there
> was a reason for not adding a test for it?

Indeed. I only tested the engine by hand. I will add a test in v7.

Best regards,

Sergio Prado
