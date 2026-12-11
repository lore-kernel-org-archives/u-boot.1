Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74023606A33B
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 21:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qam67Xz0;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=dwYW02nN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 35B2081E58;
	Fri, 11 Dec 2026 21:23:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i8GE_iFiGDJn; Fri, 11 Dec 2026 21:23:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D04081E4B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797024228;
	b=edWBDaSaoe9VoOLZLfhiVGyi9SNKOnykNgbdJQR/Whf2t5AaLjVjiNFr0PX1CjQk4ZWF
	 I/ot7VUy7TQTziW1lWc/NKXLewkqQBPz1o6L2vdPDOaCJc5cAJhZKFh8DxjtLSXcb9hjF
	 n7K87A0UVd9dvBG+tS5Dmzn8FUCo/uH32+i6JUfX8JCbUSpNZQ6PrzAW1fGGKGw97Qfpu
	 CJq1roghlo/8gTJU5Y+ns2gfjbfVroYlOvUUUSu4auUXy+68K7qcNYBbAd2pX3adHAVV2
	 cpjLYusjq+WjMErCZ66TNvta3nZBCkQh6c71KyUsk4Ks7wRy16Mgi9JC1s+MGFuD2dw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797024228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CirLNIYgXE95ykkHMt7rGr/8lbSSwsNNMLRIyZp3iHU=;
	b=noKi6nxm0Lopmoixq1gp/yqVtmI4WvUi4VJqZIBby+yzjD6cFa/wTz1dZ2PgSLtFSl53
	 xyGjuLDHXmvSEFd9gxaWu7JLrqukP9B+A7NfMdEd9M8MSbj5T0Q1WZ+ScOnV2V3HAa6PK
	 4+Aqih531+8kRShOqESgz7C9FvuBwu6JHk4bLr7qsiUvvLq9Qd5BmtRh3+d7Z18XNPvU2
	 mtmbyz92S3NqvJcru2LFKiiY01sojFLS0sSo3L4M7QTt9sF717O9+Rr/kqWc6guRXYgqA
	 83CtMQAheA+niUtL0D0bKDVJCBazBWfNSYmTFkxY3K0G/b7dkhbUhS9QvA8FY89P2+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797024228;
	bh=CirLNIYgXE95ykkHMt7rGr/8lbSSwsNNMLRIyZp3iHU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qam67Xz0atB/htAnq4EduILOKcQwkY3jAH0+I/gAMeBK1aKkY5jpmNXjWlk9XM9Gx
	 QipZI0t3SPZvHNDxXr7ibU9XW85pxMu/LR+JcTU1LNnHhlCqS3gWS97Z1C3q2lRcA+
	 cVTf93puWKDj9K4bg7hfTh+6zNEEfRGFCsOMBLx6UdUTzVqkttsHW3zFYwf/Hrt0/5
	 3otW794aW9HqBIFoRA5VKewGlDWyj3r7JVgXj0hg2cNHQxKPAHXX11ZVTFb3TIJcRa
	 QLqyYVI3Ot5Nt502Z1CqScRXoNElt3MGJmdCVMK+6eC9YT0Eur3yciQ1iy8rhBFHlp
	 AtBpGUYM+FLKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D04081E4B;
	Fri, 11 Dec 2026 21:23:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D17F7750
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:23:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C3B5C6068F
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:23:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LGZ0yCDQoD-U for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 21:23:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BA3E560632
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::;
 helo=mail-oo2-x00.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=dwYW02nN
Received: from mail-oo2-x00.google.com (mail-oo2-x00.google.com
 [IPv6:2607:f8b0:4864:31::])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BA3E560632
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:23:44 +0000 (UTC)
Received: by mail-oo2-x00.google.com with SMTP id
 006d021491bc7-71b2862dbeeso289473eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797024224; x=1797629024;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CirLNIYgXE95ykkHMt7rGr/8lbSSwsNNMLRIyZp3iHU=;
 b=dwYW02nN4NuKfU7Hn2y0IHsdO39MJPwdXBfvlFhWxQ/Vx7zAxCgQ5ibC0UV3GRUdPd
 mhz/LocyzD2KmJyfHDO/CNVUGTUA7PdEGiLrk8Z3AD0c44VcOd7Z/qEVIeEt4m79vTR1
 UyeuGQtvAIQufJhSXTvMe2dnl4uyTs3ZIqGZ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797024224; x=1797629024;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CirLNIYgXE95ykkHMt7rGr/8lbSSwsNNMLRIyZp3iHU=;
 b=uG2IzhjloEswdZDuINZ0DaZ0CITDP5n0cGWjUzZX1VDRCMDFleG6h1eHt1ZwtzFFrX
 mRe/eXgdRv/kZq1nyvz2LiB4oi9ehrA+YuyMkRLR6Ij+rEigOt8jNCOxyVQOHMuBqXvb
 4acb/GG71Mk8tQi0zyRnhPvxtOq0LbCuarY5SFn3t0xC3zx7HvSLiIQCL6I0oX03vDT2
 3Zl/zwBF/phtDZk1HK4kAiGDGM2ar5xo7+TexuHyDIoV6QSMpnA5RR1AjW9XoBS4K2lL
 c24vPjWD7iimYMAMoYWTI8SJLYtrG+RrAv0m/dEXmlBjJh0EtC2tSG6SPQujrDTl3ZdL
 6jAg==
X-Forwarded-Encrypted: i=1;
 AL+hErEPJQyioswRKB5tXVnd0rGqqtc6fO8VQo83G7AdQURBEzp+LQx/ToFRTFXjb56AdgrkfJWNHjo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/8Fyqj5UppUOOfa8six35WPYcdlEDZ4o7vZMuy07qSMHSRz9YS
 BPz7P3XoPSFsAIKyNiWPooj7cUJQsHB6HTDWWXfAdszAgkkcI5GHhrzuqZSBpfBBduc=
X-Gm-Gg: AZFdTZfZEYJdigulxNTIA63RdroIH9+IqOFPzO1XGUSObr30QLsLVwD0b23Ne7DDza1
 Emgi+b1BpQrBHVV+Hfe+Jc2drDHFphDnBvVmR61WSxBnZGBAYZE5LwBDUlCSuyo1J+HsEXXH5C5
 sQT/0bwY650HRKnCYCTBrsWPTCtzVqm7DVupHZHfr+6WD3RjAY7ZDViQ/IJnW4rTFnySkhItL3X
 sFbqmpYxmWWJ5nsJcE6/V6w2aWL37MoDdEagDNlgP21hhHCI3n3s9gy1NAM47gVcrXZxC87M/DR
 hi+FPd50XLoOAucgpY1/7wTPNsFEcziBypm6HYKo5nKmkxXVIiuxsFTePacek9CprT0va6zTy35
 o9DwUmui+Ml2UqOgqKqrTKSyT7NxSfc70nrvv6F7LorDL0ckU+IhAHhTNH3nIsp+Nq78MYTdVoc
 ClIHSDQmejGmK++eILw4J+4orTMe53gFxi1atOoKt7xkdpTOrd3HvkkoVSU1rLo64N7rAG5gdsS
 1quu/XF39hwMHEWm3o030uuwwrT/AVPtgTkzGyoxw454oI+IPn2bXSn6/pH0WUTCIXS6a70T+Yx
 4XHe5cU8XSTv70X9Chm6psnzJLVOKI2r2pB4FhLzrI+9i+s2vyCgCfOcB7XDYtg7JRNHSv21WSr
 WQ2fPbE9+6Qoyx/p5fBiUOmDu1LC9Oww+4lLz5i5uT/iX3zFZWvnFZ9YQ4zu4aXDDTzcsSbAdLj
 NSfk+UxtakmMUQONtERlx491Dh+TOvXV4=
X-Received: by 2002:a05:6820:f02e:b0:71a:d76b:fb39 with SMTP id
 006d021491bc7-71c4cd5735bmr3103004eaf.2.1797024223990; 
 Fri, 11 Dec 2026 13:23:43 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fad8d21b4csm3154866fac.1.2026.12.11.13.23.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 13:23:43 -0800 (PST)
Date: Fri, 11 Dec 2026 15:23:41 -0600
From: Tom Rini <trini@konsulko.com>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: "Ekebergh, Niklas C." <niklasekebergh@ufl.edu>,
 "xypron.glpk@gmx.de" <xypron.glpk@gmx.de>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Subject: Re: [SECURITY] Secure boot bypass with out-of-bounds write in
 efi_load_pe() on 32-bit
Message-ID: <20261211212341.GC3263933@bill-the-cat>
References: <SA1PR22MB492721DD859ADE42C65B2178DC532@SA1PR22MB4927.namprd22.prod.outlook.com>
 <CAC_iWj+BBWw+JY0G8BHnoR7=WA=n-_xWFwgMhc+zDZ+x-htHaQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Ly5AMojj5sV+rw9N"
Content-Disposition: inline
In-Reply-To: <CAC_iWj+BBWw+JY0G8BHnoR7=WA=n-_xWFwgMhc+zDZ+x-htHaQ@mail.gmail.com>
X-Clacks-Overhead: GNU Terry Pratchett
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


--Ly5AMojj5sV+rw9N
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:17:47PM +0200, Ilias Apalodimas wrote:
> Hi Nikklas,
>=20
> On Fri, 11 Dec 2026 at 22:51, Ekebergh, Niklas C.
> <niklasekebergh@ufl.edu> wrote:
> >
> > Greetings maintainers,
> >
> > I have discovered a memory corruption vulnerability in the EFI loader (=
lib/efi_loader/efi_image_loader.c) that allows arbitrary code execution wit=
h a malicious EFI file on systems using UEFI Secure Boot. efi_load_pe() per=
forms an out-of-bounds write when loading a crafted PE/COFF image specifica=
lly on 32-bit builds. The write happens before the secure boot authenticati=
on result is enforced, so an unsigned image can corrupt memory and gain cod=
e execution even when CONFIG_EFI_SECURE_BOOT rejects it. I've also requeste=
d a CVE ID from the MITRE CNA-LR and will share it once assigned. The detai=
ls are as follows:
> >
> > virt_size is accumulated as virt_size =3D max_t(unsigned long, virt_siz=
e, sec->VirtualAddress + section_size(sec)) using a 32-bit unsigned long. A=
 large section VirtualAddress makes this sum wrap, so the relocation buffer=
 (efi_reloc) is allocated far too small.
> >
> > The section-load loop then does memcpy(efi_reloc + sec->VirtualAddress,=
 efi + sec->PointerToRawData, copy_size); writing attacker-controlled secti=
on data past the end of the undersized buffer.
> >
> > efi_image_authenticate() only sets handle->auth_status and continues. a=
uth_status is not checked until the function's return, so the OOB memcpy ex=
ecutes regardless of the signature result. I have created a proof-of-concep=
t EFI file that writes the handle->auth_status enum to 1 with the memcpy th=
rough ARM32 QEMU emulation. I confirmed the write with a GDB watchpoint, an=
d then confirmed that the efi_load_pe function returns 0 (passed). However,=
 in order to get that specific wrap my VirtualSize was huge and clobbers su=
bsequence memory, so a data abort occurs after the function returns. I can =
send the PoC over if you guys would like. So essentially, anyone that can u=
pload an EFI through network boot, USB, or external media can bypass secure=
 boot and implant their own EFI, or just take over the boot process since t=
here is little mitigations.
> >
> > This is on v2027.01-rc3-63-g3257d2b37be, the most recent version.
> >
> > For the patch, it's essentially that before the section-load memcpy, en=
sure VirtualAddress + section size does not overflow and stays within the a=
llocated image size, and compute virt_size with overflow-safe arithmetic.
> >
> > Happy to help answer any follow up questions or test a fix. Please cred=
it: Niklas Ekebergh (finder).
>=20
> The issue has been reported before. Can you test [0].
>=20
> Tom, Heinrich, since this is public now that patchset was mostly sane.
> I asked for some changes but got no answer. Since the issue has been
> reported publicly now, I suggest we amend the changes and append the
> patchset before the release?
>=20
> [0] https://lore.kernel.org/u-boot/dacef858-56d7-4708-b784-16b0133bb6aa@g=
mail.com/

I think at this point I was expecting you to pick them up and spin them
one last time as needed, before either sending a PR for main or next.

--=20
Tom

--Ly5AMojj5sV+rw9N
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaxxp1AAKCRAr4qD1Cr/k
CsyOAP9CSu94zXVZJkF5gsngNUpKOZliHNdK8bpe2zJG5DFiugD6AyPHwbjouHMs
6GR8pBHRa8+oXP2b5vS5L8kYo7S7iAo=
=mEfZ
-----END PGP SIGNATURE-----

--Ly5AMojj5sV+rw9N--
