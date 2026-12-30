Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F93606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 18:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Gm1SiVWY;
	dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sqF9K8su
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF62740585;
	Wed, 30 Dec 2026 18:17:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t2vy6-HpIVPD; Wed, 30 Dec 2026 18:17:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 428B140595
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798654657;
	b=R5YG1xLwawZ4mibrNkC7lD7RghWMgYuF31C94n4CYxvlgOFP23PhVPxK1/Gl6NkIbAkc
	 UK08kwOio7+HVpq1Gqsc39w1gqUlZ8ofCsnxy7QHCHdelevLLmvpgmCaEJAzJRsT9eCNs
	 kFy4amBYAP5w8pKpWkDxfAhkyBoUALOrwB1rlzwCMXXJRN+6OS6NGFQ8s0U/2uQ4eeQPX
	 +04YV3RS+1Y2hQIoqhXZEEhZy29BH7zVFTAeATJUW0oFhio75D88nFERZg2n1rMbmGnzn
	 /IxebgnI3rGDPDsgd6/SOMv0jf3/hnVeRMWN7zZo0qM3IkHycQn0VJVr5Aldud7QTsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798654657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=psdTgMSisG8LX9iZQrYBe4JcA1ymtflMbcX0FJ9V06g=;
	b=MSR4OY/PNLoqOSCs1qCH/FluXBMrxG7nCCOtVUrSZKZbosHKupRvzSryuISPa90MxhMi
	 AFvZxmn6ZtSYmCV2LToaM2qlCo64lF5zteJvtS7x+sIdi3x5yL2xkgcZpf/bahlZpbkJO
	 iVNN1T/APfu5R1pcVDKoM7H3GwH52SsHQk+EgIVTLZdg8Bp247nps8mPfikGF3uNNw9AF
	 ITI/a6O8Gu3oTy9GL/XtCZHrKzDSL9cf3vWcQ485y8IlV8+uFVtnExDABECKeNkyb3Dxb
	 /zKFNywDMwqXVIB/idt98s7gfP8qXhCEmYto23mPN2a7505Dtodo6T1ZXkn2fJetlOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=fail header.from=e-labworks.com;
	dkim=pass header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sqF9K8su;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798654657;
	bh=psdTgMSisG8LX9iZQrYBe4JcA1ymtflMbcX0FJ9V06g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gm1SiVWYfOFcnzQyzCv8/2teyDsKcwNGtPfgssf5Xzv13hiVkoIMoTlMZh/KTrhEY
	 QL3Y/omfH+r+roLQqwC1McbeiosxMEu0vIAD7aUTOIRB36Ut7f4kEBNLljjTlnDG72
	 2fqfUxk5Xjg0UoIEPs3IFxsgj9WrDnAsjg5UUcFaDSRK8RB9eg6eaBamhe7mEfKhM1
	 pB05T8ZaFM5kEAhk+u5WOBssqL5CglLtL7Bx1NktqEURa1URPhyUmh+1sLSvS50D4F
	 thyexcitfb25rghihWNd5A6klQubYGoCEDXDe1VSHRSsMUSkOcWan0VgFxCsxwVwuh
	 KWA7Vg+GionJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 428B140595;
	Wed, 30 Dec 2026 18:17:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 978A9D3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:17:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6907140595
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:17:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JyLF16rnllpA for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 18:17:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 928DB40585
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112c"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112c; helo=mail-yw1-x112c.google.com;
 envelope-from=sergio.prado@e-labworks.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=fail (p=none dis=none)
 header.from=e-labworks.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=e-labworks-com.20260707.gappssmtp.com
 header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=sqF9K8su
Received: from mail-yw1-x112c.google.com (mail-yw1-x112c.google.com
 [IPv6:2607:f8b0:4864:20::112c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 928DB40585
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:17:34 +0000 (UTC)
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b92a98d179so43805817b3.2
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798654653; x=1799259453;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=psdTgMSisG8LX9iZQrYBe4JcA1ymtflMbcX0FJ9V06g=;
 b=sqF9K8suaZBGS+5wojoTNGiVk+ICmIpWwJXGsV/EgUnVzlqdQ2Ls4GyiesuNUjEoJr
 FodcyhtW2ATBDqJ57j2FHuyq4SjCMAjTmFQpOr8Px8rP5Dod1/3BYDJApIfOcVY9WaMx
 P++zjBHrFBH0lAOoobQF+L45c1hHouEzVM16W+Q6c4WO6fXKMAPSsU7D4FggvZQQjG/w
 k5PywsU02rd0QPSyWqXt8F7YntogslR3FXMrnADTPAo/2aNn6ydr7Waha7jsNaq0Nnuy
 IGqu2BWhq2/qEqzOlaPA8ybB2p5KQCHKYdzQSgz8phTS65/oXGHhKKq4iogbJUIHAzx5
 MwEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798654653; x=1799259453;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=psdTgMSisG8LX9iZQrYBe4JcA1ymtflMbcX0FJ9V06g=;
 b=aP+tTtfz7ifGdpGFt85Sibd/VPvdUn+ROOhWnnvxuQE2qS9IcZ8FwGS1tpVFoojpO4
 Pghn+tKg/sL1JoC206iAwLQjslgk7iVmoqqdFUnnpRMHG2eo6fu8zKYpZuGl+8BnxTb5
 9++Hco0QjPyao46Kn/RIzUD/IxwowXSLmUJbe82vRiQSFmA+BN8ptcBRxc1795VK5crZ
 Un1orDaR444meaHyjYVmdfoRA9Cd77PgvCtRrKgFOlM0ho1QEOklL2RIJrLtb5J5sE8h
 PeQAN0hz5fZuz7Rlfj/IuJNNZpYJMVdu+E0flWWCXdUPvtSiB2jmL7Ff5JLFFhAyNp7c
 HQUQ==
X-Gm-Message-State: AB4q+uHu+bZcqrupAthaACTBnPyoNKUJh4C3vhXSYMN3/9OgGfBD9fdw
 ggiKFj5iwv/rgm7Fg0k19d54X+RGqla683K6rOfg8naeR9BqCJi6MC8tBHdJuwNDzGhkTIjrduV
 UVNFs3OzYB8c0JIGmHnfd3b0z8RPk/OqfBLl0NgnwHw==
X-Gm-Gg: AZFdTZfKhgpbSpsU2jyX9ZXhFgsjxg35PCpOUjGiAhb7Ozgn6AC6gmsVRxxJeh+GH9u
 Yey4eiEuYI/Wi9wOgVRUxsOEJHQZ1dqz8+a+Utd3Uo1VhbDKsczIKoFALbNk3Wkk4GCkMXVt+7d
 e1RRVdT4DMInZK0WCqvtrtPPi8iG7ampFoh0k3jhAA3VDE4sPYRckhzop2DyqH0PwkC3FSfCcYj
 rh6ic2hib5tIxA6CsTlZ1dtc5q6lcKo5Vms5m0vJjzHX9943XH0j62yBRAMSZesSjvR3c849Gfg
 GxGQ3Op87kECLetZj3PDKbdWTmrC8pP09+2OJgThF88qpyvNYt9seWqVmQbt6Lt1IV2Bc6j2Iij
 6z3g3P8Ih0Vf3KwL15qfceEtnPzhVVOke0MbnDlCS6DDAtX0cMlXLsxmf/VPIEipAhgZBFkc43/
 GlX/bHrfjjaUDNPFFLfA6T1RU3A8CxqH5HFjHoaytZncInsJlcXrU=
X-Received: by 2002:a05:690c:e1c7:20b0:8b8:ebf5:1466 with SMTP id
 00721157ae682-8b919321eacmr40754907b3.30.1798654652998; Wed, 30 Dec 2026
 10:17:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260728113535.128601-1-sergio.prado@e-labworks.com>
 <20260728113535.128601-5-sergio.prado@e-labworks.com>
 <7a7df675-96bd-4483-bb29-6a4d67b97a07@cherry.de>
In-Reply-To: <7a7df675-96bd-4483-bb29-6a4d67b97a07@cherry.de>
From: Sergio Prado <sergio.prado@e-labworks.com>
Date: Wed, 30 Dec 2026 15:17:16 -0300
X-Gm-Features: Aa3M54pzwS1tLoVP1-O92ruwP1bH03h8Hlg5EeLhKvesq1swG_41AB86bgakv6U
Message-ID: <CANu7NGt6-u2=SPRuMZdrq1eXjOr2xVxbj_MmLxh9RoHkDxg_Rw@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] binman: x509_cert: support PKCS11_PIN environment
 variable
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 trini@konsulko.com, 
 alpernebiyasak@gmail.com, marek.vasut+renesas@mailbox.org, 
 ilias.apalodimas@linaro.org, pbrobinson@gmail.com, sughosh.ganu@arm.com, 
 wolfgang.wallner@at.abb.com, xypron.glpk@gmx.de, jj251510319013@gmail.com, 
 Wojciech.Dubowik@mt.com
Content-Type: text/plain; charset="UTF-8"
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

> >           self.assertEqual(U_BOOT_DATA, data[-4:])
> >
> > +    def testX509CertPkcs11Pin(self):
> > +        """Test signing with a key in an HSM, with the PIN from PKCS11_PIN"""
> > +        self._CheckPkcs11Provider()
> > +
> > +        token = 'x509-test-pin'
> > +        key_label = 'testkey'
> > +        pin = '1234'
>
> question: should we use different key label and pin?

Yes, I will use different values in v7.

> question: should we have a test for pkcs11 engine?

Yes, I will add one that takes the PIN from PKCS11_PIN.

> > +    def testX509CertAddPkcs11Pin(self):
> > +        """Test adding a PIN to a PKCS#11 URI"""
> > +        add = Entry_x509_cert._add_pkcs11_pin
>
> nitpick: do not use a variable for a function
> I find it makes it harder to know what's happening by quickly looking at
> the code. You can keep it if you want, I just don't like it :)

Right. I will call the function directly.

> > +        uri = 'pkcs11:token=t;object=o;type=private'
> > +
> > +        # No PIN to add, so the keyfile is unchanged
> > +        self.assertEqual(uri, add(uri, None))
> > +        self.assertEqual(uri, add(uri, ''))
> > +
> > +        # PKCS#11 URI, in both the provider and the engine form
> > +        self.assertEqual(f'{uri}?pin-value=1234', add(uri, '1234'))
> > +        engine_uri = f'org.openssl.engine:pkcs11:{uri}'
>
> question: is it really supposed to be
> org.openssl.engine:pkcs11:pkcs11:token... ?

Yes. The format is org.openssl.engine:<engine id>:<key id>. The first pkcs11
is the engine ID, and the key ID is the PKCS#11 URI, which starts with its own
pkcs11: scheme. I will explain it in the documentation.

> > +        # PIN percent-encoded as required by RFC 7512
> > +        self.assertEqual(f'{uri}?pin-value=a%26b%3Fc%3Dd', add(uri, 'a&b?c=d'))
> > +        self.assertEqual(f'{uri}?pin-value=a%20b%2Bc', add(uri, 'a b+c'))
> > +
>
> question: should we have a test with / in the pin?

Yes, I will add it.

Best regards,

Sergio Prado
