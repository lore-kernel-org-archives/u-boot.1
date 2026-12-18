Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A7B606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 19:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IqOyJjw4;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ApVQ7l0+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95A28606DA;
	Fri, 18 Dec 2026 19:57:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zT5kteEWVJmc; Fri, 18 Dec 2026 19:57:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CA530606BF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797623826;
	b=YQ51Bzvx7A8LwjJsE2UO0s8t1mHW2n9MLVALrUK+STOd/ja4ZlE6tlfj4Lg4x7hksUNl
	 D+ODoM/TxrN4nC8bqAHA9p0JMXhzuYGff6F2pVMpSoFozblXmp+mrArxihmrMRAlnGxgA
	 TDJhSLHR6/MsxtopC4F1eixfG8F3qzP5WeBYv25Q7l1TPFmiduaEreokmTKSUg1vFnQYa
	 N7XroIjFCmUBFMwcwIEZnHA3LTOqC1sMUiLf7HrDBiQKGZieCNS4PmLZakq7SgsgnDVEl
	 zsRmp0JOk8cvMXbWDMnWxsmKtpCWzj0iNO9c3ckhfvRQY36HwL9bUVAS6op3qidb6TQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797623826;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=1BZfKdjhBzQV2eeGawyTkfdn1r7udwZHAkHfjrwj0NY=;
	b=HDS6DKoPnLv1lVfEZz+vl4aJASGzYblHVOK9aXfAl+Xm2Bk2gE6OnbPY+v5VgYhkF4wj
	 tBAy+jFK4ap/yMYtXeeVA++umb89H826xxe299sqc2KYGhivemLWX8K3RPguWGd0GsCFZ
	 j1Jl19vwqRc5Q4szUnJ3Akjqq98lbioWKXF0Za2EBNbPj/5kZF8UkiyEfhcDvDytoyDpH
	 QOxsHESVntRJ5B2rUguMW4fbxD5NjzU3+Bs1yjw9Q7phq3INqdK7qwpzd9ySnShg9l2se
	 EzOboyIT5Y+OBkGEuxqXR5FiuqQc5sg1HFScKVDKUS+jo4q0UnTI+iryhKyktFl3PMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797623825;
	bh=1BZfKdjhBzQV2eeGawyTkfdn1r7udwZHAkHfjrwj0NY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IqOyJjw4000TugXlqU8mGGg+arM9f4U2IkXlBziYzoWB7TDym2eI01vVQKNL5YCz3
	 1tHVMsNX5/ewKbgHZS8l9yjy6T603+NZw3ssEFTFW+lyGVl0HMQY7LkXp9M3Qai4kD
	 ieS5TuKwF2cTqxBIkp8gxgb8XW2s49A4K128WhJ1pjk8gQKlD1Dx4hS/icm+S7/dF/
	 F8kwejS6LMgAPWAT/UBYAzO7TEhNSAP1U644frqdQczqyIGUdFATjD2sY4Mf750rfz
	 7HHRx1yT4pq4y3XbttRK3Ehi/u7gJ6gCcZvi9PfmIvknMiw2h88Ptc8109+4l2Tqr+
	 XOpoqH/SBXwyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CA530606BF;
	Fri, 18 Dec 2026 19:57:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 38C99D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 19:57:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 29EA54008F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 19:57:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VLgyAhZT6EpO for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 19:57:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6821E40070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=ApVQ7l0+
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6821E40070
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 19:57:02 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-6df5e315bd1so2232992eaf.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797623822; x=1798228622;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1BZfKdjhBzQV2eeGawyTkfdn1r7udwZHAkHfjrwj0NY=;
 b=ApVQ7l0+5b9JCPtenfN6AW3+x1+GE4wYLy8zsgo26ot5t0SWf+3eRAnOAC00UY3Ne5
 OeavqQ39hmaqgBLqX/Fn1xixXZTWvF3fBJRizlEkxXcHqGPP8eY691kmXYaxHOhI5bod
 S6rHkgfuu4ypzMdPXXwbTqRewRuvhHJ4/+hnA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797623822; x=1798228622;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1BZfKdjhBzQV2eeGawyTkfdn1r7udwZHAkHfjrwj0NY=;
 b=uZ7GdGmXiIsxGXXhgvXtnc2li7qZlmvkXVEvVmdfrFSxByB9tkZyJe+rG0Y74KjOdR
 oTr2KijeeD1ZPVYHqINCc+v6T+Ft9dF8b6jHYyrydq2ggyxEsBBr4CBVj23jC4d66MIm
 btTkkftGzO2OUxTo02WwQSKbgGgqz1A1XSsG/QTUYT5dY77c/o/K2hoF5dVhfVjZZ7UP
 lqoLWKYdVH9zKcdfCL6dZogCuRA4w9vlFiw6lvfa6pcV4EkBKRB8cDRPAEGhx9bI1ufG
 rv8Qd4hHX8JUz5IV7kiJjiiKuPTaChGpJeqyhqMhEz7wniVNnYDvnPevE3UJgyGjyJ1N
 NGEw==
X-Gm-Message-State: AB4q+uFCEEUsNZs3iTBJFbOvUASePx8vcmZNtl+WGTV5NCNbUzedLjjc
 gaTTLszg4XHS8YNHjsAr7JG0/8SdpNI5WIm99M7Ho3aDrrEGTIT5BbT3v7K3P2yiFCU=
X-Gm-Gg: AZFdTZejtUlU6DPJgBzR37bZsYY9MMs6SnXJukGZv4Cai1+YfD3qbwt5PhUAe2ddh+L
 6wECqD4juzZHQd3NIC7jAKlMW1EmFI3u7dtlDgUx73PSaZa1GcpfIDOG/8vZqk4OobA3IgrVuP/
 dPxXO4Lnfxizk6Q/8e1Bh24la1byXV6aBjuT1ry/Vhm2BJMWglwoIjXxY9lxZxcz3qxys31HAv9
 jM0kxpddQx0MXuC/qj/pak2/tyP2I17wAbG04F9YeVkd41K8BrsIBjl402eL1MLNYWV0IHHc6po
 ZroxxisA4lGHtcWJrCARZVzJueYkcdZyN7mQJs/0aasLnvbTlt1jdGLWAa9YkdbPZenG+Ug6DYE
 RmkfVQpP+ABrWLmbFHIQ5dm2ddtVXS2Jp4Wg5lE0qNRNbF09QISunTW5TS1/HbxorlQ7qkdV1DR
 iRyJySfOZeXt4xBY/EooONTPEZVc/Qsatph6gt5kbpvUNyPnkrRfnJcdqwPP1o6/WIdNZ63w30f
 Tfu9mdR28ZUzI4QwFKnwBKKrKQ3J33HOBc0JE/YJurMAoQQaHxa23zYKiKVcbRKOjv2ehgtjDSx
 dDXdhd1Cbct8Mb8GMlS3GLgRvFRUFMeF4tpSFNSH2oelCilucruUYQtrGs6zbHtS5SRM/hpkf/N
 Qa632wTJhIZa80K2fdFn31jVXm1FTLGti6ztk578qW7pe1CgBUL9Nx6FDBPoqWQK4/RWHz31B0H
 1gWt00vQQ15xgjbgLnJ/l8yMIg76oCX+1NU1ojhDB6XWszciyDDJql
X-Received: by 2002:a4a:ee0f:0:b0:716:d7b7:d3ac with SMTP id
 006d021491bc7-72a2b50a58fmr2188347eaf.57.1797623821969; 
 Fri, 18 Dec 2026 11:57:01 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bb3186d6sm11746166fac.9.2026.12.18.11.57.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:57:01 -0800 (PST)
Date: Fri, 18 Dec 2026 13:56:58 -0600
From: Tom Rini <trini@konsulko.com>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Alexey Charkov <alchark@flipper.net>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Denis Mukhin <dmukhin@ford.com>,
 Carlo Caione <ccaione@baylibre.com>, Peng Fan <peng.fan@nxp.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: Re: [PATCH 1/2] disk: part_efi: move the backup GPT to the end of
 the disk
Message-ID: <20261218195658.GA1599652@bill-the-cat>
References: <20261130-gpt-fit-image-to-disk-v1-0-9de516d88948@oss.qualcomm.com>
 <20261130-gpt-fit-image-to-disk-v1-1-9de516d88948@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="uGJVk+6Ae1GVNf9e"
Content-Disposition: inline
In-Reply-To: <20261130-gpt-fit-image-to-disk-v1-1-9de516d88948@oss.qualcomm.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--uGJVk+6Ae1GVNf9e
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 03:34:47PM +0530, Balaji Selvanathan wrote:

> write_mbr_and_gpt_partitions(), used by "fastboot flash gpt", writes
> the backup GPT wherever the image's alternate_lba and last_usable_lba
> point. A GPT image is often generated without knowing the exact size
> of the disk it is flashed to, so these fields need not match the
> device. The backup GPT then lands in the middle of the disk, possibly
> inside a partition, and flashing that partition overwrites it.
>=20
> If alternate_lba is not the last block, move it there and recompute
> last_usable_lba to end below the backup entry array. Refuse the write
> if any partition ends past the new last_usable_lba.
>=20
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---
>  disk/part_efi.c | 73 +++++++++++++++++++++++++++++++++++++++++++++++++++=
+++++-
>  include/part.h  |  5 ++++
>  2 files changed, 77 insertions(+), 1 deletion(-)

This patch introduces:
chromebit_mickey chromebook_jerry chromebook_minnie chromebook_speedy) arm-=
linux-gnueabi-ld
: warning: /opt/gcc-14.2.0-nolibc/arm-linux-gnueabi/bin/../lib/gcc/arm-linu=
x-gnueabi/14.2.0/l
ibgcc.a(_udivmoddi4.o) uses 4-byte wchar_t yet the output is to use 2-byte =
wchar_t; use of wc
har_t values across objects may fail

Please check in to this and fix, thanks.

--=20
Tom

--uGJVk+6Ae1GVNf9e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayWQBwAKCRAr4qD1Cr/k
CiKKAQDVsJbywOmnDUmXWGHiEWtWQTkTQlOXXo7kiPJ6m6BMBwD+LArgMG309dm5
Jg9RBJ4uvzF+7TKEgNFObwApQMCe6Q4=
=A9yD
-----END PGP SIGNATURE-----

--uGJVk+6Ae1GVNf9e--
