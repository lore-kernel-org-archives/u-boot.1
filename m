Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52503606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 15:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZpZA8u/Y;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=abgrTQHO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 983EB80C11;
	Sun, 13 Dec 2026 15:31:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8JS5iaMjy5v8; Sun, 13 Dec 2026 15:31:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C315580BDD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797175919;
	b=LTPTdpx2nLDJbAhsSzxmSP5Kval0A6ahzLls4MJlscrkUeK0tnWPC5BPCcyDW2gk5Jhb
	 9rn/lRn9aWzOP8yGR89eF9pLEf4TNeHAYPDXJee12xg0PjWfUv9RqffAqegXi53qRTB8t
	 lgKI81YOLUHb+qY/0cjCMTd72+F0W8cTLCRYzIg7BykHv8+06nr2aAEyyOpZ5fZnW/20K
	 h3QvfWffEDJR0kV/iNYO+EZ1LDq3VPG7IgJBUB7X+pfnbYzoUSl9+jsQhwvPpMdAVjMug
	 vvst6rSaFuVdOQzsjwIqA3oHGbV+VP0iVvna96zmfG5SPXx/iDaPpEfA2vYn0SKw/BA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yqs0a029f/9QAFc6ucF2OA50X8svzaY3LnwO0PvQLhI=;
	b=gtb7JJoghN8Z//2+pDMb4WuMs5ApmBXV6nF6rIz++/TTxFuFKwULArlTsvevVs9yk2PR
	 l+761IrrTNFGU9KPPlaIJDaZRb8csTYZeVTFp3wv2pbqc/MzqyoRcR1Rgr9+E2K5iUZyv
	 Wriy1vrAinRqkVZjGy5/LXFb94oaGobRRZtsBsS8+eSUV7uC4LapuVFoWY1o4vYypDLYa
	 QG5RKdGqz9Z02bhxhsPb4AFh2EKllQmliMMpavj+f7LX8Ix2gq2VvJ6bLzGWiiofCCmRX
	 x50FusXUYylVZxB2q0bkHKFGcfW7wdmPdY7QzzOH5bFt3tDHET3W0FEIhsArSfqzjmA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797175918;
	bh=yqs0a029f/9QAFc6ucF2OA50X8svzaY3LnwO0PvQLhI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZpZA8u/YlrQiGWcs3X+9d+Gf90l7leX6lx6nvCS75Lv8n3TpEYhO7g4DJ0xrh/lD3
	 3kLgXit3K7jvXsh64qz3PFZfHINSBKWxP6QJixwqTT95pyrJ/6MC2MlrVf4dT3Iu0q
	 UGseocJMQR9LHoSEjlJ2WwD3yjN6uKYAdnmy1plsKE94qX977pIdUw51C4BuwvZcJi
	 qXOx0hPki8k/gsM6NpJpqSpsSO7cj6vBkOdwL36avDCjsYxpgPpE3j2a1adqVUTpmp
	 BzSP+sjI+N3qPQ90cTNpXdW9ogikZClKyKQGr/l0OM1p/fLu0OAguqjKSDRN95vg5p
	 vVKZ311i1xYKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C315580BDD;
	Sun, 13 Dec 2026 15:31:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 630B8111
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 15:31:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 55476605F3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 15:31:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e3iWM5J9lZpD for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 15:31:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33E5E605EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=212.227.17.20
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=abgrTQHO
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 33E5E605EB
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 15:31:53 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797175911; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:qeWImydZYvglbdLagSvBStZjZPZ8
 3xM0n7oJrrqRSMyzTl1caS9xFYxTDPs0Ax35rMGjUDvBHdv1zbP60e1Qlp9yqjJjtnA7GUjARaS
 5wgIlWxZuz8OqsY4wn77heL/LLajKbE1VjXYJ/OxA6Ky+rQQbmEmpQLNV2Z6vQiiFnusNWbeqaA
 mPdp3A1r5w8/OBosL5kniY1+zgxwKgkAVGTimuN1wrv3clkVAooVWoUgp1A2oqPwTXJjvPbajWp
 oIQF3HZMFbbjRAhARKvqY4ujwX+E31OCFu9K1CTkJbpDUXxXS23LCpBb/eJaaGtirK2z+G0ZuZ2
 JoKnk2Fz3fCgWA==;
Message-Instance: m=1; h=sha256: jfv5G2dn95rqPuf+i2m/Z824DUON9DD/z6aoqv+v5i4=:
 y6ZbU5L1O5JJms/r4s2YaP1+p6WAk6x+Dae+AwwJ37s=, sha512:
 gAiKbfCF0pwV1MNtVosi2WRoLutO4bXSv63ASOe8fWdm8snbHlsweRkpJ8T0/c/+s5HokD2G7rAHxxa1k4lADw==:
 Vb/Ikz+2Jc+mPxrIElt3TjK4XQVci3zKPOvV7E+xFSzYF8o7BP3oKrnRzZFUixiNXrxtR4rhW7hbui5WNEF5qw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797175911; x=1797780711; i=xypron.glpk@gmx.de;
 bh=yqs0a029f/9QAFc6ucF2OA50X8svzaY3LnwO0PvQLhI=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=abgrTQHOUO0IJEkWBNQQuAZBGSMOd3M/3B13NVmoW5qomlAJ6JugfHw53dLghC/Y
 uUnuColShkZyNFPXSTkiZHxagGoCV+YtFxCeBMPFB+LGWsG1oDPfH40dYIQITZhYB
 AOHnBP8XqjJMm7+O4tWMJK6nQWMQIUJVP8fLmcjwx4U2XuJWT3wcs4pEsVM80lJBg
 ltrVLdcuSCYVBmD95NycZNHmxWd1PXVnM87c9CJPCniHdCGTTmSRpXruR6I7dvHBd
 AMZ1/iYUzNzgaRlSVSHt1S4P9ACZ2YYkV1KAA4nTcd0QpAvkPUMNniOEdGrLecU1f
 /MKqFUY8/xCtmIEx2A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MxDkm-1yMrvi42zg-00xc73; Sun, 13
 Dec 2026 16:31:51 +0100
Message-ID: <b36845a7-9857-4a90-b513-8251ff4b8481@gmx.de>
Date: Sun, 13 Dec 2026 16:31:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] disk: part_efi: fix two out-of-bounds reads on crafted GPT
To: Dilip Mallavarapu <dilipchowdary21@gmail.com>
Cc: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org,
 Alexey Charkov <alchark@flipper.net>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261116210148.15202-1-dilipchowdary21@gmail.com>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261116210148.15202-1-dilipchowdary21@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:6CPx0zuDNtIQzj2VAktiN8dxLJ6zahKuE9J9ZDQ572I+/vzxPyh
 A5l9ZJ7KRE//dtmmMSvRX8+9MLV3CbL2kNlsixieUds3V99iT9yxbGQmSTt7VdvJmIqYkiU
 bq4a76SlkzWfGUCGgalvw8gNW0p338UNl9RgQfAYJkmsljK7WkyKfzytYXBjgaFqo8tr3Uv
 J9gKoQosiSrWS5wK8Nqlw==
UI-OutboundReport: notjunk:1;M01:P0:P7eNpSBYmyk=;pSb36xHXaVsSM4K0eBfsGxqjSMt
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/16/26 22:01, Dilip Mallavarapu wrote:
> Two attacker-controlled header fields are used without bounds when
> parsing a GPT, which is done automatically while probing a block device:
>=20
> 1) alloc_read_gpt_entries(): count =3D num_partition_entries *
>     sizeof_partition_entry is evaluated in 32-bit and wraps (even on
>     64-bit), under-sizing the entry buffer while part_print_efi() /
>     part_get_info_efi() iterate the full num_partition_entries with a
>     sizeof(gpt_entry) stride -> heap OOB read and partition-name info
>     leak (CWE-190/125). Compute in size_t so an oversized array fails
>     allocation, and require sizeof_partition_entry =3D=3D sizeof(gpt_ent=
ry)
>     so the buffer and the iteration stride agree.
>=20
> 2) validate_gpt_header(): efi_crc32(gpt_h, header_size) runs over an
>     attacker-controlled header_size on a single-block buffer -> OOB read
>     of up to ~4 GiB before the CRC is even compared (CWE-125). Bound
>     header_size to [sizeof(gpt_header), block_size] in is_gpt_valid().
>=20
> Signed-off-by: Dilip Mallavarapu <dilipchowdary21@gmail.com>
> ---
>   disk/part_efi.c | 30 +++++++++++++++++++++++++++++-
>   1 file changed, 29 insertions(+), 1 deletion(-)
>=20
> diff --git a/disk/part_efi.c b/disk/part_efi.c
> index d8751297fbe..9f1d2953556 100644
> --- a/disk/part_efi.c
> +++ b/disk/part_efi.c
> @@ -1095,6 +1095,17 @@ static int is_gpt_valid(struct blk_desc *desc, u6=
4 lba, gpt_header *pgpt_head,
>   		return 2;
>   	}
>  =20
> +	/*
> +	 * header_size is used as the length for the header CRC. Bound it to t=
he
> +	 * block that was read so efi_crc32() cannot run off the buffer.
> +	 */
> +	if (le32_to_cpu(pgpt_head->header_size) < sizeof(gpt_header) ||
> +	    le32_to_cpu(pgpt_head->header_size) > desc->blksz) {
> +		log_debug("GPT: invalid header_size %u\n",
> +			  le32_to_cpu(pgpt_head->header_size));
> +		return 0;
> +	}
> +
>   	if (validate_gpt_header(pgpt_head, (lbaint_t)lba, desc->lba))
>   		return 0;
>  =20
> @@ -1177,7 +1188,24 @@ static gpt_entry *alloc_read_gpt_entries(struct b=
lk_desc *desc,
>   		return NULL;
>   	}
>  =20
> -	count =3D le32_to_cpu(pgpt_head->num_partition_entries) *
> +	/*
> +	 * Both fields are u32, so the product is evaluated in 32-bit and can
> +	 * wrap (even on 64-bit builds), under-sizing the allocation while the
> +	 * callers still iterate the full num_partition_entries. Compute in
> +	 * 64-bit so an oversized array fails allocation rather than overflowi=
ng.
> +	 */
> +	/*
> +	 * The entry array is indexed as gpt_entry[i] (sizeof(gpt_entry) strid=
e),
> +	 * so the on-disk entry size must match or the buffer and the iteratio=
n
> +	 * disagree. Reject anything else.
> +	 */
> +	if (le32_to_cpu(pgpt_head->sizeof_partition_entry) !=3D sizeof(gpt_ent=
ry)) {
> +		log_debug("GPT: unexpected sizeof_partition_entry %u\n",
> +			  le32_to_cpu(pgpt_head->sizeof_partition_entry));
> +		return NULL;
> +	}

Hello Dilip,

Thank you for your contribution.

The check is stricter than the UEFI specification:
The value of SizeOfEntry must be a power of two equal to or greater than=
=20
128.

I could not find an instance of gpt_entry[i] indexing in branch main.
Function gpt_pte_blocks() uses gpt_h->sizeof_partition_entry.

Please, send a revised patch.

Best regards

Heinrich

> +
> +	count =3D (size_t)le32_to_cpu(pgpt_head->num_partition_entries) *
>   		le32_to_cpu(pgpt_head->sizeof_partition_entry);
>  =20
>   	log_debug("count =3D %u * %u =3D %lu\n",

