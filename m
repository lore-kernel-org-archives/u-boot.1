Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3E0606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 12:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yezsv5c/;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=s/rzjfs7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 54C4F4064A;
	Sat,  2 Jan 2027 12:12:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sOQ1VqSonbBy; Sat,  2 Jan 2027 12:12:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7708C40660
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798891948;
	b=jizPDmOhsWovPQJ9EfZgM6Txc5xDxsul58VCEV97fPfF7MOpmqEH6Cb665UyWztvGAYr
	 +Rrf1cFSTjIKbnfrhg6QFoNhaQ0a+vLlg+gR7LNbdJ1vhsjPBzQmYC6T0rzwMj4XxMsV7
	 0NGiXnDf/iwyh/ckCNKTGVirihM8/4e/7lyG3UIijZiF3CMnYS7tt2Iv6R4dP1cBhnIA8
	 xuqT3ufvxgREnE7n8MFiYAvKsM6PoEtk14KNUzFQ5BrlVOKRnz66u+WdsS8RGY7O5XtMK
	 6AIxYYeJBd5OVusrpsBgZ5GjZbyJonp8i3Ur/Kko/VzWCU6okOgKngO9sXqXIjJqcHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798891948;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tyoVhjPz0o358Inv5hD5phG0KmpeaDB57rZKrehjC6Y=;
	b=jHrDkAyBFPQe41Gjy1DOi3GCtu3SJM8IsVFP7qjZNDd32otzVuBN2Q+X0caa4NaRYdmF
	 wPo5y9H/1Jvhaw2VilxR5a88DuCV92DqNYmWf1QUxylbxHriQgBfGXcipFuI0AaKpjpPP
	 OZ+Dn1QmN+6mUeYLGeznQjYxA3AaiCm+++tFpK3JrhEIwLS7r98GkTu5ORXU1S8kTsnP4
	 lo3v374JdggUOa0CKjbPGj6DIh0J4O5dyEcyFgMH1YKMN4kmuTO9h5uIy6CrWx0D0PreU
	 y7gvoutDm+jhvkPPIsjBfD//vE78EHtARqRhYX33bafWcw8wrgSlvNHhqiu4Iov22bg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798891948;
	bh=tyoVhjPz0o358Inv5hD5phG0KmpeaDB57rZKrehjC6Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yezsv5c/sa2Dh77c49nROv3dMmORCVX8zU2PsbXNTUo7Fywg4g5w7nTmLJ9jnDbPJ
	 d0HVYbkqzwQyqzp8Xka1+0obteaIfvYkONpY/CLfaALfFaA7cW+O/9MvSXVxn0NuM8
	 RdRJOMYg8jPp2Ile4ZpYl2UULlfcREIpASAHiR0XZZ8QMcAlkmUEzlRfKXvY3XkpJF
	 jka9WuFIROIs5bTN4L+eTZEPqywnuchKj/PZNPjtqLPaTm0to3ZAejT+IfBpF2OTY7
	 o+WSGlG5qRHuUMdVSIclmP5sZo8vleqNFP4ASkoqBYXLXFmkMYjgjHkjW4+m20kW17
	 /aMSk2uaZS4fA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7708C40660;
	Sat,  2 Jan 2027 12:12:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4FFA3D7
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 12:12:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 32C09807C9
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 12:12:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oYc-ztX4qhR1 for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 12:12:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E4D30807A1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=212.227.17.21
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de
 header.a=rsa-sha256 header.s=s31663417 header.b=s/rzjfs7
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E4D30807A1
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 12:12:24 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798891943; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:I/WV5uqRF/7Vg4lyGcuGo8pqaiCF
 2mo4z3JUTrzzohJO0JGItE+5dPATw0syS1wx0MYim7J9DrmE4VjTDFXRKeDEsd6t7ZJ9a1f9ruM
 b3Bo6O3DaP1Y4ZTeA4PGM2EHY2xxrb3baAX50jfx24kyUTnb1yHDoyR6pL2J8NO3NVxXKIGJ6vJ
 IPgsW/CdTLBK3PEdNKQgdo6VWFM9zQtxxAtYXta2HpRyaoPwQj66FSRpMQ9adJJyXSlIxMx7xM3
 qymv58oNjtB4LhGBG1gjWZ5YjU5CmI6QKZRkuryhoYBkE7CKGpf9IGsE9rem/x7oCQnfKITY6pQ
 vUpMiUD7jcs07A==;
Message-Instance: m=1; h=sha256: 0oc3vwR0Lns1eVSlHf+r3yEymQ6ZaTwk7YEmvbX3RSo=:
 rKBwqXpL9ZMr/Q6C0DxtJ7lSpL49QifHIz4WnkXH2Cs=, sha512:
 gqylBHD4Tyx05YAws+ORYY82Y/Y4fmlTzVC3OKyob1Dan+CwaxO7sN9b38qOTnuwkDoWQLP6ZpEDaYWcgkYA4g==:
 BZ1PoWVj/c9KqsaMef0+eFB4rgqydfxKOwhbG0APkvuNLHmHIGIqM0NRNIaNKErEdCTgAWOJe9q0vxkvnDLZ4w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798891940; x=1799496740; i=xypron.glpk@gmx.de;
 bh=tyoVhjPz0o358Inv5hD5phG0KmpeaDB57rZKrehjC6Y=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=s/rzjfs70FHHQPgKF5iv0hDjWFC3Sw9zVCLLUxCW5AQM8ka8JJrftO1AhSuqhhD2
 lzCEm8FUA+g2+aid0TmS8t7lm8KXqBIj/qcz7cJFMnyVrKkk5wjBRpoy1satCvyEJ
 0RWMYN6iW74e07xkvRXtY4AnLnpprCAbReeNz82xrpY1YCGwmfNbHGKwqTuECoa9p
 7bbb2P/afqxDt+zLQNbxHV0Yzz6vSN2PM4teysimKPdt14JNgORJInkTymy7q7OyD
 Xx0m3rzOkNE6gG0dGi6A6PXkx8VNikdI9jDSzxTMplw2wpLvB9g74QM42TIQkKK9D
 re5RWmayDeSSTO70dg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MHoNC-1xYPFC1vUM-004fvO; Sat, 02
 Jan 2027 13:12:20 +0100
Message-ID: <db14eb9d-ca98-4661-9deb-050cbd1689a1@gmx.de>
Date: Sat, 2 Jan 2027 13:12:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] efi_loader: fix capsule filenames sorting
To: =?UTF-8?Q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>, Hem Parekh <hemparekh1596@gmail.com>,
 u-boot@lists.u-boot-project.org
References: <20261217-qsort-v1-1-80502a74b8ae@arm.com>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261217-qsort-v1-1-80502a74b8ae@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:i0dMMBM1PnhUhHH1g/rqJnEi3pul6yHk5zZhuSZpPCw3HpQphMc
 GkWt7FHzTakL/k24ttXtkGyQYY+qoDSiRuBiyhxwCTb9ElIC/Ql0FBw45HVAgZqhqWWH6CR
 04HvWaKgbcOx2S0Zx6zpTawjytVogKEQndRmMobUU20U6CjMexgoQBneI7SttprMUlsbEou
 N8YQn5+WAWRf8CfkAnJGg==
UI-OutboundReport: notjunk:1;M01:P0:7tg9UIhf19g=;tguSVOcr3Y94sN4QvwSfFjeCAuu
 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
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 19:55, Vincent Stehl=C3=A9 wrote:
> The efi_capsule_scan_dir() function sorts an array of UTF-16 filenames
> string pointers with the qsort() function, passing the u16_strcasecmp()
> function directly as comparison function.
>=20
> However, the comparison function in qsort() receives two pointers to the
> two array elements to compare as arguments; two pointers to UTF-16 strin=
g
> pointers (u16 **) in that case. This is one more pointer "level" than wh=
at
> is expected by the u16_strcasecmp() function.
>=20
> Fix this by introducing a new cmp_u16str() function doing the proper
> pointers dereferences before calling u16_strcasecmp().
>=20

Fixes: 93cdb952382b ("efi_loader: adjust sorting of capsules")

> Signed-off-by: Vincent Stehl=C3=A9 <vincent.stehle@arm.com>
> Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>
> Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> Cc: Tom Rini <trini@konsulko.com>
> ---
> This can be exercised on the sandbox with the following command:
>=20
>    ./test/py/test.py --bd sandbox --build -k test_efi_capsule_fw3
>=20
> For further verification, the test in test_capsule_firmware_raw.py can b=
e
> manually modified to change the order in which the capsules are copied:
>=20
>    128  place_capsule_file(ubman, sorted(capsule_files, reverse=3DTrue))
>=20
> In the test output, verify that the capsules are listed in reverse order=
:
>=20
>    =3D> fatls host 0:1 /EFI/UpdateCapsule
>                ./
>                ../
>          106   Test02
>          102   Test01
>=20
> Also, verify in the test output that the capsules are considered in
> alphabetical order:
>=20
>    efi_launch_capsules() Applying capsule Test01 failed.
>    efi_launch_capsules() Applying capsule Test02 failed.
>=20
> (The failures are expected.)
> ---
>   lib/efi_loader/efi_capsule.c | 20 ++++++++++++++++++--
>   1 file changed, 18 insertions(+), 2 deletions(-)
>=20
> diff --git a/lib/efi_loader/efi_capsule.c b/lib/efi_loader/efi_capsule.c
> index a77810fa15c..fb54f1f078c 100644
> --- a/lib/efi_loader/efi_capsule.c
> +++ b/lib/efi_loader/efi_capsule.c
> @@ -1020,6 +1020,23 @@ out:
>   	return ret;
>   }
>  =20
> +/**
> + * cmp_u16str() - Wrap u16_strcasecmp() as a qsort() comparison functio=
n.
> + * @a:		First pointer to UTF-16 string pointer (u16 **) to compare.
> + * @b:		Second pointer to UTF-16 string pointer (u16 **) to compare.
> + *
> + * This function can be used to sort an array of UTF-16 string pointers
> + * with qsort().
> + *
> + * Return:	Same as u16_strcasecmp().
> + */
> +static int cmp_u16str(const void *a, const void *b)
> +{
> +	const u16 *str_a =3D *(u16 **)a, *str_b =3D *(u16 **)b;

Thank you for the fix.

I would suggest to avoid dropping const midway.

Depending on compiler settings this could lead to a warning
(-Wcast-qual, cast discards 'const' qualifier from pointer target type).

How about:

const u16 *str_a =3D *(const u16 * const *)a;
const u16 *str_b =3D *(const u16 * const *)b;

Best regards

Heinrich

> +
> +	return u16_strcasecmp(str_a, str_b);
> +}
> +
>   /**
>    * efi_capsule_scan_dir - traverse a capsule directory in boot device
>    * @files:	Array of file names
> @@ -1123,8 +1140,7 @@ static efi_status_t efi_capsule_scan_dir(u16 ***fi=
les, unsigned int *num)
>   	 *
>   	 * TODO: special handling of rightmost period
>   	 */
> -	qsort(tmp_files, count, sizeof(*tmp_files),
> -	      (int (*)(const void *, const void *))u16_strcasecmp);
> +	qsort(tmp_files, count, sizeof(*tmp_files), cmp_u16str);
>   	*files =3D tmp_files;
>   	*num =3D count;
>   	ret =3D EFI_SUCCESS;
>=20
> ---
> base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
> change-id: 20261217-qsort-b35d2d0de502
>=20
> Best regards,
> --
> Vincent Stehl=C3=A9 <vincent.stehle@arm.com>
>=20

