Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8A1606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 21:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WbiJTXAj;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rsBbWsg+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D8D6840ACF;
	Fri, 11 Dec 2026 21:18:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dJ3Gww-H0Rv9; Fri, 11 Dec 2026 21:18:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C83CB40AD1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797023910;
	b=memWsBlLMTNKQ1Q1WrzbIDyK/IczDKJ6JTNMiKTg8xD06y1fieBOPtu2VXM97+lWk1El
	 7BI6xZzdZ3JwE16Jr3/iyX6iRCPL+/zv+YjjhMGAh7nLfOwo3bo4TQ04kxS6aLCGgxidX
	 Eg4RTrKSY8NJypLTOEdihUeTcUgiQQ0N60obiU65CAMnJWsLCF4xjUJCTyG7s5hW109Sa
	 R/toolRbmdNhBfx9AXlxL/lscznhqSkYdUceyvJ5w6jwf4dKrQ77qwZR72w6VX6blesGh
	 hEXtXPxrT65Mvd+G9kqoZQn8WUQDQZY2moFLuJPI0/5ONajMC0sZPMczzFl3e6xcI1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797023910;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=RG4e7bYKkFyIoBty1YjnLDIDnJ9BVQHsLii3YsvlIcc=;
	b=PSIilFRueUFGKjFznkIb+b2PVQsvZF186EMAOvBWP9bmDvUCpIv9YzYu0nqOmQTXcv1r
	 S5r2+tvZW4gI7+w0DTwNQDIKrzzm1q7JS6ESbcwAiYUHygf+7qlwO1PhOX0zDUVtDSR/5
	 rirZUj/Ln2WDZrOIV6zErsqGPW5oZ7gPzhQ7HsHqX96GvXGzcSJljBuH0SNJYE2xHAcS5
	 CcQyzccIbY7tjkHZZlI1j2cm0ZKdL7GKMf/gbeCY8L89hf9GAsx0qnszXpgBx/a2VU+6P
	 7BwOCITolBxeXAZcAEng9jgEZ7btAyguSxds66CKgNrD09j0um9c+QkFJah63KQ3S9g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797023909;
	bh=RG4e7bYKkFyIoBty1YjnLDIDnJ9BVQHsLii3YsvlIcc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WbiJTXAjTvCeLAicUG7Q+AwQUaKtpo7GS+zT0mDYOHvA/ju6UmntuUhDXcSlAa7Oc
	 F8PmWWKVLMQS4r84alqlTK2T+4lcsscBodtVMUMYOBhedLIjmAG0o8sYwtw0aTUKwL
	 SQvJBcx+PQ98ZtfPToJ5RjR6seLSoztp/xq9jm1iiAVDmbSrhrM9uE/WZbzwLZK0XU
	 WiqzvUfnaRbbryhjCVYj6hifvgxnSl08b0MnehTsXQB6tqIkvIv9wbS8DTW3te+hkb
	 rDwVCw9WiCtEFDM1TMKoUISD2MCSWXAHzkBEjZf0Bc5Z1wqswwoi+gZLZnbjSo7tMG
	 Qpf7JxNqqqBGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C83CB40AD1;
	Fri, 11 Dec 2026 21:18:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BB7A0F3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:18:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A17008109A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:18:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FZ2yQ_Bpf5Ob for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 21:18:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9129681099
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112c; helo=mail-yw1-x112c.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=rsBbWsg+
Received: from mail-yw1-x112c.google.com (mail-yw1-x112c.google.com
 [IPv6:2607:f8b0:4864:20::112c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9129681099
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:18:25 +0000 (UTC)
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b76a7ecf59so5618597b3.2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797023905; x=1797628705;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RG4e7bYKkFyIoBty1YjnLDIDnJ9BVQHsLii3YsvlIcc=;
 b=rsBbWsg+zd4g6uYG9mh8tP+3Z6X0SWJpOX/Kx7fRKsngdMQ3cUB3hYm/yfFGZe1/xC
 Diz3QYj6Ub3Xon6CtVacaoWMNPUJ43gEgeR7JBHMswdxRTkxrL34k4qH8vrDRVx6jBSR
 iv0F+3UoJ7ScAfPOdu+7Y2pvb75aaUwfwxY1HPv8Al/QvpkeXoYprids9wp1JCD2JaBW
 Mu5pSErthS3RsOW1bMGcOv07rwvTqny3mBco/1aUSltkKJ7Lvn8G9ci7q4IqUW7NHxk/
 Fe7cV/aHQPGpDRS/tmB5wra0cVACK1K2k1tTV4DKjPuPZ9zcFEsG35+pWOa/Tqm5pbq+
 wgTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797023905; x=1797628705;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RG4e7bYKkFyIoBty1YjnLDIDnJ9BVQHsLii3YsvlIcc=;
 b=OLfLULU+TD2AvJZ+wk658SOvkUrFaPjqzYyJBSEnGstxs/+RoKl5OgloCcVuWXuZif
 OiLGGo1mUIAok9xZyjZ7nGyMbiNmmsS4rbDeV1tj7DJAJCVT1FePGAEGWCM35UCzI/xm
 JjZ2hdWNiKxLEMDQ1jZD17cRiS6sPTV6b/IbA3G7FXyk/oM7e2JCyUBfzJiB5X9UrW85
 d5G9GHwgPUj0pvPVYgMA26JhGFEHRlF1j0xQts8iKyCayRxRF07IE4wHsxa9nYrZLJ2G
 dlRub2P2fy4vr0qRsJP9L38u4/7/9mhATW5QRQjiUzy+xpISrPorEgFzLUYE2LeLizE9
 Fyyg==
X-Forwarded-Encrypted: i=1;
 AL+hErFHPpxuxV1fEdv9ufO0yCN7IS+Ws1FMZA8jiOffR7mYMcyxp3dsv5xsjDQihKMxip2WOcug3Xo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHyNgT/gynlWh1uW7htZe/va6nedhsedMfIH8ivG20tIEh8fT0M
 B+4Leq/p+m5TH6KfZ4v64eW4B90TvPeaUwzePWX4k8tNZqWKBU84oWXXCK/aiK4dEbpyX5b9yzh
 pCoOQiPPbySimj/dqOEWZcVGKfRnxnQTgHVHbCDSlTw==
X-Gm-Gg: AZFdTZfg3kxovrDiuUThpLJFW9ywq7nco/+volHwxr178xAW0YLCzmKwTK7Jf3n/yLH
 cKOPCVQ+7tNPSabzmap8qbK3Nz7GfSXOZMcOmiA5CNTGhgdk5X+cF1xIZty/4toBUtdsJTlTtEa
 nonSANJC/GzNtRCl6dsTHXJa4B/TjUcnEJou02Mdb80QPjRVsW+mhBBr9mqzxQuUnGU58/IEC1U
 MSib/3n7BB4188DcODA+FDofrWxPzS3D7qPi8+rjH+SzWQM+EjJIWf8xIUV06qzh5uK6rvyj7BE
 +k/SC9v1mMuE4zBbJDWRsQhyjbFPyFco5/G8tlDdJhdJKsdFxtLsFFCHHje3aJKb5buj+2ZC1JV
 pn7SeGc1KO/fgGW/6y+vnrgjvZ3wsw/26xuyx9bi/r59t5EsiqWubxVqzN/KWhAnZbSMjaqdzeC
 Yayx5EZWhzJYYBeNrOCCHphnlE9A2n5tYtA+MWjjvPtOcbCEouBQhE3KOLG4ryotueIvOSbsDWd
 dBhKnixBb4JbwOZDpM/JdcE8ufkQS2DUzTbD/wHsAyL/WGXUZ/ACK9nBqEFuG2bYJT+yPi3GeMp
 Do7XA9mpz/OzLnSZJ0ITM12Cvu7Q0mKYDQyZH1tQud51Ek8qBZUUJ17wv3vIUThMF8gb5wvr+4U
 NFtV95Y6KrPjkVTsDyP6LiQgKylRxtslCeYeXOfeJ24ChLDh4qGlUfthtrxOmlK7y/Ftq8rLqJE
 pQCHIKokYS0UsoOKTsB1Fd2dFBTyJHNZ0bSN5CNXap+GeWl7cn6QX1BchCJmF5MSEFdepnSg==
X-Received: by 2002:a05:690c:a5c6:b0:8b4:e2be:7a6c with SMTP id
 00721157ae682-8b75ead7837mr14415037b3.32.1797023904493; Fri, 11 Dec 2026
 13:18:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <SA1PR22MB492721DD859ADE42C65B2178DC532@SA1PR22MB4927.namprd22.prod.outlook.com>
In-Reply-To: <SA1PR22MB492721DD859ADE42C65B2178DC532@SA1PR22MB4927.namprd22.prod.outlook.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Fri, 11 Dec 2026 23:17:47 +0200
X-Gm-Features: Aa3M54pUcHcZPEI1RcHbtZyPq2JOUKZaJoU7AkHpXBaujaNjPhlJTrp9LyhpA3A
Message-ID: <CAC_iWj+BBWw+JY0G8BHnoR7=WA=n-_xWFwgMhc+zDZ+x-htHaQ@mail.gmail.com>
Subject: Re: [SECURITY] Secure boot bypass with out-of-bounds write in
 efi_load_pe() on 32-bit
To: "Ekebergh, Niklas C." <niklasekebergh@ufl.edu>
Cc: "xypron.glpk@gmx.de" <xypron.glpk@gmx.de>,
 "trini@konsulko.com" <trini@konsulko.com>, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nikklas,

On Fri, 11 Dec 2026 at 22:51, Ekebergh, Niklas C.
<niklasekebergh@ufl.edu> wrote:
>
> Greetings maintainers,
>
> I have discovered a memory corruption vulnerability in the EFI loader (li=
b/efi_loader/efi_image_loader.c) that allows arbitrary code execution with =
a malicious EFI file on systems using UEFI Secure Boot. efi_load_pe() perfo=
rms an out-of-bounds write when loading a crafted PE/COFF image specificall=
y on 32-bit builds. The write happens before the secure boot authentication=
 result is enforced, so an unsigned image can corrupt memory and gain code =
execution even when CONFIG_EFI_SECURE_BOOT rejects it. I've also requested =
a CVE ID from the MITRE CNA-LR and will share it once assigned. The details=
 are as follows:
>
> virt_size is accumulated as virt_size =3D max_t(unsigned long, virt_size,=
 sec->VirtualAddress + section_size(sec)) using a 32-bit unsigned long. A l=
arge section VirtualAddress makes this sum wrap, so the relocation buffer (=
efi_reloc) is allocated far too small.
>
> The section-load loop then does memcpy(efi_reloc + sec->VirtualAddress, e=
fi + sec->PointerToRawData, copy_size); writing attacker-controlled section=
 data past the end of the undersized buffer.
>
> efi_image_authenticate() only sets handle->auth_status and continues. aut=
h_status is not checked until the function's return, so the OOB memcpy exec=
utes regardless of the signature result. I have created a proof-of-concept =
EFI file that writes the handle->auth_status enum to 1 with the memcpy thro=
ugh ARM32 QEMU emulation. I confirmed the write with a GDB watchpoint, and =
then confirmed that the efi_load_pe function returns 0 (passed). However, i=
n order to get that specific wrap my VirtualSize was huge and clobbers subs=
equence memory, so a data abort occurs after the function returns. I can se=
nd the PoC over if you guys would like. So essentially, anyone that can upl=
oad an EFI through network boot, USB, or external media can bypass secure b=
oot and implant their own EFI, or just take over the boot process since the=
re is little mitigations.
>
> This is on v2027.01-rc3-63-g3257d2b37be, the most recent version.
>
> For the patch, it's essentially that before the section-load memcpy, ensu=
re VirtualAddress + section size does not overflow and stays within the all=
ocated image size, and compute virt_size with overflow-safe arithmetic.
>
> Happy to help answer any follow up questions or test a fix. Please credit=
: Niklas Ekebergh (finder).

The issue has been reported before. Can you test [0].

Tom, Heinrich, since this is public now that patchset was mostly sane.
I asked for some changes but got no answer. Since the issue has been
reported publicly now, I suggest we amend the changes and append the
patchset before the release?

[0] https://lore.kernel.org/u-boot/dacef858-56d7-4708-b784-16b0133bb6aa@gma=
il.com/

Thanks
/Ilias
>
> Best,
> Niklas Ekebergh
