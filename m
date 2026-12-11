Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C2F606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 21:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GAX6/OJW;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fMhpS5KI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 98D5681255;
	Fri, 11 Dec 2026 21:43:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rpKrVJQS3iz5; Fri, 11 Dec 2026 21:43:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1086681279
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797025433;
	b=RRtqTxzTyKv0k11Lw8QthkuJ55QGk1pkM/2iI+b+9uIaqiDw1ffetfI2CZrdPt9ZNOfw
	 vUtCQduWBwkRY5W5XXcU2Y0DY7fdW00V6J7QaJBW1JSb+O53zbpxzNxkUitxuLn+u2uKc
	 C2k6kA5Xf+LVHONAxyikp11OSZUj8s/Q3vvgT8nq3r9Wda9+1PGDbynTqvQDBg9yxYfh8
	 2zjg1SKJeP6jXMHwbaQ1Xk49oPSTmYnIYXtIdfSKoyyhU5go+ZTmEwv+xDNhNsbVDVA3r
	 QZZibHkxVvIHXAKEU3t9thzhn602KEVAdJ+BZtqaqiAnGBk0yLZX/mGN0TlJpUlB7yQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025433;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BdhrsXsJbfdayzBzINoo/atT4nLQe4oyn/XCKa+BQUk=;
	b=Xz78LRbFv5Qn7x/jazJdMQuzpXSqjGyv/Yv9BC4eD6XMvZHziftq8vU45vOyIxtXhaVk
	 Bp00vf/9drWAYK2s3O1ZN5A1/YmptP3crtgKbbqM4M1BF4c1Qwn8eeyxxB4EeDHM2j6DT
	 Alk0DEf8Y8GtmQMPkzXoFlK4Q4HCsykA4nDaom3rb1KqWnJF23NA27lpPPVgWSbk26cea
	 RW/KJc/dRweH2OF6Wf4JUZzgW8v9RoUSYQRxxIigQav6Pdf5g5MY4BLnJ4tb2JP2fU5TZ
	 UjrGwYIPNOkEAq/Y2rKWDDlY5RtrNF7rQU4NPK2cgdJVOYLOhvXaHGAxxJMa0VxAOyg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797025433;
	bh=BdhrsXsJbfdayzBzINoo/atT4nLQe4oyn/XCKa+BQUk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GAX6/OJW3gbYPsp7i9ZYk9auB6Y2DbXS8Ozn+OfYER2BIYCiEJJOnhZ5eEVqbzIR+
	 tl5Xm0zbz73LbJ26AltSUpTc1vFXmmLq+uu2MSCmGWBXrFMtl12qaCo6qBwEeA0P4r
	 rOM4uxsiYTATy78XjYSgycj3P7NJlbB046k7GEB0ovfrtZOCSACQ3q2gJEYCBTp/S0
	 3gbMn0jDO/z7uUV4iT5OzAdadb+BX7OuC4Ps8dLMQJIIpOA+ybMGfR7DLhcTM0kQEk
	 LRBC5fwsPtQNwQXVg810jhx0S3XCchHC3KUWTFIKWD/z6rb84Tl7WWKthn1ikbYcPB
	 tK+uNxjMi4aNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1086681279;
	Fri, 11 Dec 2026 21:43:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A1F0111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:43:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2B9F4406C2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:43:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6u7_sr2Z_jtA for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 21:43:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DB97A405EE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112a; helo=mail-yw1-x112a.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=fMhpS5KI
Received: from mail-yw1-x112a.google.com (mail-yw1-x112a.google.com
 [IPv6:2607:f8b0:4864:20::112a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DB97A405EE
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:43:49 +0000 (UTC)
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b5f67966adso13158787b3.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797025428; x=1797630228;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BdhrsXsJbfdayzBzINoo/atT4nLQe4oyn/XCKa+BQUk=;
 b=fMhpS5KIAlvG7lOenGhumOJIX6MCiVUor5vhDR0nC98roCjUYIz9ud5mBD6F89npGv
 /lLW925hRegkxbjqWmcRSdFSFOQOyF33Rz2cauWwh3edQYMv7q/dUhlyKbM1WQZk35YK
 IeekINr9AEN1mLK9c1pvE2+4lvCtEfULK0tcopXzdGrlt5dWEzH3R/izD1R5HqsDr+cz
 iFmiKKHutnkE6V+ZuvQVfZl/OUiCv2vOeUbLC52+qoQy8JBBtF7ULsSYl7LYqJJsiY1m
 LaRLd7dTcJwToPD9wQdL4DhrhuQaW8dlu87kV292yora/yU9Xc9GHEx0pGy+AXqAsjFo
 CwJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797025428; x=1797630228;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BdhrsXsJbfdayzBzINoo/atT4nLQe4oyn/XCKa+BQUk=;
 b=T5oXpPFPGrZRe+xOIz1tW9zdU0dz3QcM5oPFiS8ywS6t1B7Ire4bYZjhNj8NXfyP/v
 UnDZ61YrH7IlFyfSapy3EODNhp7XALqwvPV5RER4eb/zW9BDupZI1YpxDYpaDg8iqHde
 RZZwiJIiMfyKBJaBM42I5iiPaSnjy9txIRgcMHn39yxa6agcWxkGvRjWIuD3wRWeiO6v
 cj8Qo2aiO95z4KO8l94a6CDyXzRvzRuJwWglQ/FgOV3axlPWecSRljWQBqUOWIx9yFsc
 nRbTDF2/FMvqqrgoOR+Cietsaa99fJO03iawHbtxDNC6eOizNomP1Uo66jo6uNUzDSqJ
 Q7Xw==
X-Forwarded-Encrypted: i=1;
 AL+hErESYcPGvp6IViUJV+Jat2t36eZ+GA/BA0SQOJDHrZ5TXadoUelywdaAoyMNdT/byZoUn51HE2w=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGQ5sVjL1T3g3RtQeIPlHwCt0zJ85LIZikCFzlLXThCeL9uBx2c
 DIkJ7icIWxNHLo8uYoVWzFvDIPXIkWIULueNkyZB5hWJvNTNZlmmRil76npSktFPNe2KW2vG0dJ
 CMboqdYGQynW0bh1F8tRweioSl9KbR/G0iSuyK2pJCQ==
X-Gm-Gg: AZFdTZf7mwg3Jn8RbiCvYqaIFYLIRjH4CGaL0M5xJ3wABv1BkW2o4fq9KiimrdOK1J5
 5G8q2UmClglWjEhTsl9g+pVcYDN9hLIOna+V4GcuRuPJthUJLqI1myEG6Ugx8PaCpxlgfoQ71Kl
 ZrnjRgyxwFDZtotXsbyLo8s1ecAu0u0wTew6xjKj4Qnm42f/ORvO7So2qYHASZhdzvmbB1eGzrU
 Ga6BOrGVc4TLRF+FCh3lpxaB2GlioJWSeYVrK3ROdOOy50ww/CyZoAHmuhxcENqhU00TmvRMuuz
 Ff/VsicnCz3O68Wu6mxw8W8FYncbSNd+Su2Ilh40eVItqcqQQSb65BtmwWPiWhb/3cABFEOCD6d
 bXNh6C5nwbO/FiiqjvbcLzTiuTU55P6Gw3wGcKhFXlJkxlB3E2PMuiivqX+a5AkBw8BkIxS1IxZ
 ysATW2mk4KlDf/H6LHEQ4Eiisj4KuAeS8pazPYMpD0tRJbuEclYAUKaEU1LG2QaeAp4eDYPBxd5
 JGM9vg0aeXM0gUYUXijCykN/5zYJN+IfXLrqtONU0PBQDBxkj511MVpCJP6w1+4TZPu+HfoBmVT
 e79Wa8l1wVXkNNiiK1lfijhoCq2nvbOInlYZ8aK7oLY9wXE5EwNA3KRlL1qXsNQii8owZgeP9Iu
 IG/NR+4ktc09leLSchMI9MTuv1JtvRNMdt+I7MJQ8qV3H+bdK/Db8aNbr0GCWnxO45GYRo0iLzz
 83+vQw/dJc6UmKssj2f6sBbe1YVKtiKLpVfC4V+kjzDOyEhMMTx2g7m9WCC/QmtyJAR99o
X-Received: by 2002:a05:690c:c511:b0:8b4:c545:7cd4 with SMTP id
 00721157ae682-8b75eb26218mr22717247b3.66.1797025428121; Fri, 11 Dec 2026
 13:43:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <SA1PR22MB492721DD859ADE42C65B2178DC532@SA1PR22MB4927.namprd22.prod.outlook.com>
 <CAC_iWj+BBWw+JY0G8BHnoR7=WA=n-_xWFwgMhc+zDZ+x-htHaQ@mail.gmail.com>
 <20261211212341.GC3263933@bill-the-cat>
In-Reply-To: <20261211212341.GC3263933@bill-the-cat>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Fri, 11 Dec 2026 23:43:11 +0200
X-Gm-Features: Aa3M54pp8bPWaDpvkduh8W4ZVRBbLI8pnrBXT4jaQlMXDRnXuLOPx2a09Fae4BQ
Message-ID: <CAC_iWjK07bJbVC7cBCm4OZ8G4bWuiur8B61EywveLpxFToWsSg@mail.gmail.com>
Subject: Re: [SECURITY] Secure boot bypass with out-of-bounds write in
 efi_load_pe() on 32-bit
To: Tom Rini <trini@konsulko.com>
Cc: "Ekebergh, Niklas C." <niklasekebergh@ufl.edu>,
 "xypron.glpk@gmx.de" <xypron.glpk@gmx.de>, 
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 at 23:23, Tom Rini <trini@konsulko.com> wrote:
>
> On Fri, Dec 11, 2026 at 11:17:47PM +0200, Ilias Apalodimas wrote:
> > Hi Nikklas,
> >
> > On Fri, 11 Dec 2026 at 22:51, Ekebergh, Niklas C.
> > <niklasekebergh@ufl.edu> wrote:
> > >
> > > Greetings maintainers,
> > >
> > > I have discovered a memory corruption vulnerability in the EFI loader=
 (lib/efi_loader/efi_image_loader.c) that allows arbitrary code execution w=
ith a malicious EFI file on systems using UEFI Secure Boot. efi_load_pe() p=
erforms an out-of-bounds write when loading a crafted PE/COFF image specifi=
cally on 32-bit builds. The write happens before the secure boot authentica=
tion result is enforced, so an unsigned image can corrupt memory and gain c=
ode execution even when CONFIG_EFI_SECURE_BOOT rejects it. I've also reques=
ted a CVE ID from the MITRE CNA-LR and will share it once assigned. The det=
ails are as follows:
> > >
> > > virt_size is accumulated as virt_size =3D max_t(unsigned long, virt_s=
ize, sec->VirtualAddress + section_size(sec)) using a 32-bit unsigned long.=
 A large section VirtualAddress makes this sum wrap, so the relocation buff=
er (efi_reloc) is allocated far too small.
> > >
> > > The section-load loop then does memcpy(efi_reloc + sec->VirtualAddres=
s, efi + sec->PointerToRawData, copy_size); writing attacker-controlled sec=
tion data past the end of the undersized buffer.
> > >
> > > efi_image_authenticate() only sets handle->auth_status and continues.=
 auth_status is not checked until the function's return, so the OOB memcpy =
executes regardless of the signature result. I have created a proof-of-conc=
ept EFI file that writes the handle->auth_status enum to 1 with the memcpy =
through ARM32 QEMU emulation. I confirmed the write with a GDB watchpoint, =
and then confirmed that the efi_load_pe function returns 0 (passed). Howeve=
r, in order to get that specific wrap my VirtualSize was huge and clobbers =
subsequence memory, so a data abort occurs after the function returns. I ca=
n send the PoC over if you guys would like. So essentially, anyone that can=
 upload an EFI through network boot, USB, or external media can bypass secu=
re boot and implant their own EFI, or just take over the boot process since=
 there is little mitigations.
> > >
> > > This is on v2027.01-rc3-63-g3257d2b37be, the most recent version.
> > >
> > > For the patch, it's essentially that before the section-load memcpy, =
ensure VirtualAddress + section size does not overflow and stays within the=
 allocated image size, and compute virt_size with overflow-safe arithmetic.
> > >
> > > Happy to help answer any follow up questions or test a fix. Please cr=
edit: Niklas Ekebergh (finder).
> >
> > The issue has been reported before. Can you test [0].
> >
> > Tom, Heinrich, since this is public now that patchset was mostly sane.
> > I asked for some changes but got no answer. Since the issue has been
> > reported publicly now, I suggest we amend the changes and append the
> > patchset before the release?
> >
> > [0] https://lore.kernel.org/u-boot/dacef858-56d7-4708-b784-16b0133bb6aa=
@gmail.com/
>
> I think at this point I was expecting you to pick them up and spin them
> one last time as needed, before either sending a PR for main or next.

Ok, I'll have a look within the weekend and try to land this in -main

Cheers
/Ilias
>
> --
> Tom
