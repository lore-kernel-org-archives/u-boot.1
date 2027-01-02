Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D934606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 11:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zkz19wJW;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cn752tJj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 72321406DA;
	Sat,  2 Jan 2027 11:11:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 65PwgY42kCX3; Sat,  2 Jan 2027 11:11:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 86562406A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798888310;
	b=aO0p29gu/hqd5Lplrv8zsFYbkgLbhkGK7YTstdgGz4MuzoU+QMQLwxevKEvg6O/yPOa0
	 n2FyXVgFgJviRKNXcN4H+v9bEs1Z9AVM1rHR+tXHxftNuTwi0IrsOO2nnRPPF9K9xOsaU
	 h7ucaWK7A7AaBiFvVD0Ac0TpO3jBq9nFGocFx7F3cdZ6Wkx6vO4RV3wA9xYaHvP1R5imz
	 K+f0scslq+XxYG7ZXcVvBQd8gKMmvMhN8rteCeKCJL1WAjU6jh34pF26aHOMTbJaGZmrZ
	 5i3eiEknZR9LAQbPi0CaMc+wCulbDI6IzhI8qPJMxWFDOfxtIJkAtkujaLzCzMytOhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798888310;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bYERApBpA52ImMLbvtE1EA12maREodsMfuVRL4uGjO8=;
	b=JnUsE4jVPadtVJxVkAROWi+Rye70gYdgcejJcCSjJwZ9Ryp/UfZZMyBN30x37bk9Hpn8
	 NHr7TBivvU4OZVKsc2Xnz3DYsS82Frp6M/hb4It61FwoK52qT1zHEwwQ5jkWO65UN5rjn
	 ULI+6YkgUU6AtIo58XrSTJYbuq3SmJPpG8Wig/xgh6makF7BBiKOcQsQxWR/nJ8vCGxMl
	 mLy6uJCi7hY8Qw17uV/69uQRWTg+h6X1eoQFFDaSXz9BXZJcKb2wLEpxmjZ4Wqzztx3sC
	 znBpfTcTqcgwnsZTCbM4RWj83EX4J5H4DkTab5P86nN1s/FadvkJaE6h/00+mkW0hEQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798888310;
	bh=bYERApBpA52ImMLbvtE1EA12maREodsMfuVRL4uGjO8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zkz19wJW26uHCR4XYiW3rduutbvCLMwdffeWMZhURsvbBloiKd1gxBRok6GXU6R0d
	 pWeIPjncAmyAFbySQ7GjyVdaY3MkN50SifV6vodQxe1gc54CK6+ObEYyusAjpsK/GB
	 T+buz6CKt3MmYeavm+Odf7bTvMQszaPYVT/bNdzdrXaanGfFNz7gI0YPii+vvOGzCe
	 WS2ypA1EkZhY7xRQmWoMQn94+SEubdYoW9SYQkIj+1GtUWZG8ICVbopM7acjVT+Yh1
	 zpMgF9YD94hRVOZHptRpLghXdCF3nMhD5Z/KBccLwoytPbiq0713XkmlYwU0Tm8c1e
	 5LbbMY1tr3mNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86562406A8;
	Sat,  2 Jan 2027 11:11:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8287F1A6
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 11:11:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 73C6C8063B
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 11:11:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zu2XRfT5O04Q for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 11:11:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 137E38061A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=212.227.17.21
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de
 header.a=rsa-sha256 header.s=s31663417 header.b=cn752tJj
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 137E38061A
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 11:11:46 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798888304; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:t43TocCtA0PW2kcm1hpUcyvoGhB9
 8ZOqUUkro0M5PPLGq0E0Kin5EhVursWuLW/Mg3OOcpYommc7bIsJHjslLmziAvSj7wj6dcIZxHu
 7DzUSMVatMUyD3mSq4aoED381YD/61lKE4h4USdRoYyUwiCb/ca+Fzxzaf0ickd6WMSNhJIqzul
 axzNTTE3VWkdZIDuI//t8qE5VCnWz1b08TmBHRR4mszCWeJPANTMnQYeYt6VtIxjPOMkIApp8p1
 l+uK+HevoHS+bPf4LRmIA8zHE3sJ92/FbmuFjk6JAOca/YH8WXegGKqr0y6ROR7sgjFsI2waZjw
 7gBuOuGLvpzT9Q==;
Message-Instance: m=1; h=sha256: Gn186m+eHXt+2wqDTINTlgPvxbRgR1Dib0sXwShloaE=:
 E40bQxq+C5S4kkykVEFo1dcufNYjDmsmIkDuWDKLEUU=, sha512:
 GLppvGy+paVInMt2mnWFh5pifdkXOOY0ITj8Bsss0kUi9nPyZXGdfPsXKNLOu4tZaCeeUaMcP3OyUo1v+6gzqA==:
 5QwTe2OJJqNEOBRd7FqCQs+IF9tTfvmmj5zp5quCn2iYQ+oBUywpKzTc9VkgSDnXcwCfpheuTOPoucT/hHuk5g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798888302; x=1799493102; i=xypron.glpk@gmx.de;
 bh=bYERApBpA52ImMLbvtE1EA12maREodsMfuVRL4uGjO8=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=cn752tJjun9BYh74DxJQmdStuHUn0EXwuwrKohD2jM9lKkb23f0bBpWO8JUd1xvn
 Z1eBoE0W+BsGZjasP+q8rwSpBL+sl6Hq6VUSLIMFFmff9av5zJRzOZzdGmmJnU2me
 gCum8CrFotsdhHgMnpPigxzwBp2ynaRYZWMqz5hSs77pfK7Z1tTk4qE9f3+uRMBQG
 R6gtFpOG5qg/WiS89piXZlaPI1jflWoWttI92Y6xJZN/pV9eiFIgkn3a25DAtb0Ne
 u25b2RKkntBzzz+CZlR5Jr5zIBiZttG9fuS4fylHJvrbW7ELejUdx8nmNWSdMiKBK
 TJUs2BljPN9Z00k3dg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MrQEx-1y7kug3XHj-00pQWq; Sat, 02
 Jan 2027 12:11:41 +0100
Message-ID: <c8bb6191-298f-4afc-a666-89865dd34b8f@gmx.de>
Date: Sat, 2 Jan 2027 12:11:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] qfw/acpi: Skip absent ACPI bloblist and size from
 table-loader
To: Dan Holmes-Mitra <dholmesm@google.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
References: <20261203022028.04-00-dholmesm@google.com>
 <20261203022028.04-03-dholmesm@google.com>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261203022028.04-03-dholmesm@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Yvqxm/TwKGwl2yrkYT3LRr/on4QTW7ZR9Oi6dhrG+x5pHidXT8w
 h4pmr6HMkYM0UQ/Ob875oHYTzizBbnLl+umDcFy7ORR1U+MOhxV3B2PLVOWBYccC1238fx2
 cfRvCNP5VIgGwcTcLLI6EoaMA8ofdfr+V5xTZm0D1hHzOiJorsmM9iuFYKfMcCdXmtP+sqo
 YOhK5NjJTmd547PobB+Bg==
UI-OutboundReport: notjunk:1;M01:P0:l8bCVPrOAuM=;ZOP/+hglwMFWyJ4JbLZRoLzTsQ9
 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
 NNqLIUVPRfbpdLvXlIfdnz36Uw8ErKMvdT2cw==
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 03:21, Dan Holmes-Mitra wrote:
> When QEMU is launched with ACPI disabled (for example -M virt,acpi=3Doff=
),
> etc/table-loader is not exposed over fw_cfg, yet evt_write_acpi_tables()
> still created an empty BLOBLISTT_ACPI_TABLES entry.
>=20
> In addition, when CONFIG_BLOBLIST_TABLES is enabled, all ALLOCATE files
> (such as 128 KiB etc/acpi/tables plus optional TPM log and RSDP) are
> placed into the bloblist, exceeding the fixed 64 KiB reservation, while
> a fixed 256 KiB reservation overflows smaller CONFIG_BLOBLIST_SIZE_RELOC
> budgets (such as 0x20000 or 0x40000).
>=20
> Check for etc/table-loader before creating BLOBLISTT_ACPI_TABLES, keep
> the 64 KiB reservation when CONFIG_BLOBLIST_TABLES is disabled, and sum
> the aligned ALLOCATE entry sizes from etc/table-loader when enabled.
>=20
> Signed-off-by: Dan Holmes-Mitra <dholmesm@google.com>
> ---
>   drivers/misc/qfw_acpi.c | 53 +++++++++++++++++++++++++++++++++++++++--
>   1 file changed, 51 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/misc/qfw_acpi.c b/drivers/misc/qfw_acpi.c
> index 580bef4adb..9553d89e06 100644
> --- a/drivers/misc/qfw_acpi.c
> +++ b/drivers/misc/qfw_acpi.c
> @@ -326,13 +326,62 @@ void acpi_write_rsdp(struct acpi_rsdp *rsdp, struc=
t acpi_rsdt *rsdt,
>   }
>  =20
>   #ifndef CONFIG_X86
> +static u32 qfw_acpi_blob_size(struct udevice *dev, struct fw_file *load=
er)
> +{
> +	struct bios_linker_entry *entries;
> +	u32 size, total =3D 0;
> +	int i;
> +
> +	if (!IS_ENABLED(CONFIG_BLOBLIST_TABLES))
> +		return SZ_64K;
> +
> +	size =3D be32_to_cpu(loader->cfg.size);
> +	entries =3D malloc(size);
> +	if (!entries)
> +		return SZ_64K;

Being out of memory does not make all tables fit into 64 KiB.

If we are out of memory, we should handle this as an error. E.g. return=20
-ENOMEM and handle the error in the caller.

> +
> +	qfw_read_entry(dev, be16_to_cpu(loader->cfg.select), size, entries);
> +	for (i =3D 0; i < size / sizeof(*entries); i++) {
> +		struct bios_linker_entry *entry =3D entries + i;
> +		struct fw_file *file;
> +		u32 align;
> +
> +		if (le32_to_cpu(entry->command) !=3D
> +		    BIOS_LINKER_LOADER_COMMAND_ALLOCATE)
> +			continue;
> +		file =3D qfw_find_file(dev, entry->alloc.file);
> +		if (!file)
> +			continue;
> +		align =3D le32_to_cpu(entry->alloc.align);
> +		if (align && !(align & (align - 1))) {
> +			if (align > SZ_4K)
> +				total +=3D align - SZ_4K;
> +			total =3D ALIGN(total, align);

Could overflows occur which we need to catch?

Best regards

Heinrich

> +		}
> +		total +=3D be32_to_cpu(file->cfg.size);
> +	}
> +	free(entries);
> +
> +	return max_t(u32, ALIGN(total, SZ_4K), SZ_64K);
> +}
> +
>   static int evt_write_acpi_tables(void)
>   {
> +	struct udevice *dev;
> +	struct fw_file *loader;
>   	ulong addr, end;
>   	void *ptr;
>  =20
> -	/* Reserve 64K for ACPI tables, aligned to a 4K boundary */
> -	ptr =3D bloblist_add(BLOBLISTT_ACPI_TABLES, SZ_64K, 12);
> +	if (qfw_get_dev(&dev) || qfw_read_firmware_list(dev))
> +		return 0;
> +
> +	loader =3D qfw_find_file(dev, "etc/table-loader");
> +	if (!loader)
> +		return 0;
> +
> +	/* Reserve space for ACPI tables, aligned to a 4K boundary */
> +	ptr =3D bloblist_add(BLOBLISTT_ACPI_TABLES,
> +			   qfw_acpi_blob_size(dev, loader), 12);
>   	if (!ptr)
>   		return -ENOBUFS;
>   	addr =3D map_to_sysmem(ptr);

