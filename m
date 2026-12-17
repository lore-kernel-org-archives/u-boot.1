Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3273606A684
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 10:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=etQO8xMj;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=kor5xzMt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5CAF060AE3;
	Thu, 17 Dec 2026 10:16:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9_YQfN6ENiG5; Thu, 17 Dec 2026 10:16:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A188F60EAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797502599;
	b=pVJBwrMzNkp/BOXq97WmsMWDInQUYp0OIBJbNz9p7xmL3XS7DTJJn1mMgceMdJ/nKvOc
	 d3eKVwmZp7bdkvyktRfx07YcSma3LwkX4sZuni2WY0ChOvrXcHEgBdQIIrMf/uzmAiSbe
	 YcHA/P2eLT0W28NfJFzggaqHw27USaK54htPQ1/mVJT/RAWIrF47MdKb90pwrvp1/P91D
	 5B1kqQqqPVdTcoVnX3KkEAxTgVGPDaufLw5f38MYMhyco5uUiYz4K7iyApADkLcbY8A7n
	 VQRDzY9Yga6sQaesCHtxG3I3z851tGdAlwJaEt7zjACghYKdjmKLG6QtyiSSlatOVOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797502599;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=my+NT9OuikXYTeS3B1YBXH5KpfRSQ0ysecDHkkwW5Cg=;
	b=HukF83KUIUG7Vi7SiAmwyQwV+xPQYEenevAYhGec1vc9aWVQV+2T9CnqCq97/WXFVEXM
	 f2x4gpe1DArUMHqnZtts2zxOsDQdoR6mI1hfslY4H6m+BruUAzCj2igeDZKjOo3u8Phvy
	 3sbVgA3gZpkk6s4reHBY8iLvcSs9wErEqE3tDIWuh08yGJn+u24iAnj3HNrVeKFyusNXU
	 khjpUWV4KCAx1MvnYuS2FPea/HIoD47tz93A5ifmUmHsI+678X8gZVod9vWeu8jiCXksV
	 nDNK29+C/u01r9sfTTmHJKJzykx8wN3ko8LGxRNrrydrSmbNkDSayZchuiw4i5on/EA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797502599;
	bh=my+NT9OuikXYTeS3B1YBXH5KpfRSQ0ysecDHkkwW5Cg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=etQO8xMjWP6ALQy4hd8BsnSUXF4jeONUEJTVvZRLIyLkWHZRGKYWy0DoQpkJwLPq5
	 F5ucN5bIjRKH446sujNuP7vwxgFHrzmTwUg7sZ/F8BOHvMorJdFiYsNlMwtXmKkrJX
	 7Is95dB/PY3meEChTgOGhX5ukDfY+ofi2W43kHWSEORWpTYSPPV0NwPilHc/Pdx8hZ
	 umAcFShrh0fAZyZZWnJmr9dDiJyapMWyh0HgZ0EAPbFIUmNCyJeIjxuxzMeXZgweW1
	 dT2O0Ccn5OLAheL16NgEzt4e+lde9QxEC7hGGOCGR2RXETsCtPP6JWoPOc5s735D7c
	 iG7xOKxEAF/Bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A188F60EAA;
	Thu, 17 Dec 2026 10:16:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 88598E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 79C64406F4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MHR7X2Fh7jCe for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:16:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E41F44067E
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=212.227.17.21
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=kor5xzMt
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E41F44067E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:36 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797502594; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:Y7PqucfUQfy4K9TDiJcl3pWss6rv
 tX9qsrtwByrR5WnG8RPahPVtofNa/ssrGAPGUxRfKo8ORxUHHYOV83LWejD1EqT343C5pjo22dX
 0XPkQcPpdIG1Ss+x/1RkA5TxDB4j6EtUMrnvk6/BGxa3O3y/Yfrfb9O3EqX4q4+nWzVKH9Ocybm
 CWPfuGkAXixxH0nOQB8XzBKDCjWSl+4OxHoP5yvEBKFvxp7Ch5bV/HFc9bwWgNfpRNtxvTLUP7a
 JdUY/BTR8CBWJtRde/H7WMkP3+cZkOVs2fYDsfWAtphQvz92BCniIUJ0smH8DjF1EGAZTM6SCMH
 EdfwRHzdqDscqA==;
Message-Instance: m=1; h=sha256: 2410R9Prmgzp7gb/1C1cpex7r/szZYjKc7xBzBMDVdg=:
 8ZYNDpj9/I8IHiNDH1FabxEwB+MOy7XAiI6KUnw27/E=, sha512:
 RnjLOM7hNeFKnYlBMFrcLFqZ5wTmFq4/fJPTD7XgaQUTfGkprIqXSJxofUMeYbrdSdLx66FUzfo5WAGaCnOQBg==:
 QrhDbXt4htVOa1V0/OuJL+j8OCUZ1+DlBl/3U7wO0k/qHo4f6e2+teAGPArDq2m9+b0cjFhFL5sMvXZwIzCcAQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797502593; x=1798107393; i=xypron.glpk@gmx.de;
 bh=my+NT9OuikXYTeS3B1YBXH5KpfRSQ0ysecDHkkwW5Cg=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=kor5xzMttwFitKjgsuK3KIbosfQgYUTrd9t3LkGaYYqKPNEv3+Tc77BQOr9lasuj
 fXfO2Q2MkZDnUWO3U/yMFVNICi+GDO7iA09Rd9+L8AUrVLHR42mxEhq+2xiTrvrod
 XiO4GHTIZ2ASfZ71Z5FLm0HRfN7OXdawvszgR6NhIJh2bYh5bG5njNPqKXlzU6JKq
 xGcCXUNomWVAYK0RMI1c+XH630GCfvg9Z5jkLky5/IbWImDjzA/sfscro2dMPE3oB
 vIQGiuEgJNrFJqx/ErBbFz8UZfkqa9ePbEfCvI13nGUSSSUPLMQ8AdvgubKRLsqT8
 ar5Mboi/IsJFeJQEVw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mqs0X-1y8TI13mOv-00q08y; Thu, 17
 Dec 2026 11:16:33 +0100
Message-ID: <961e2cc4-fc5f-4541-b70c-ee99dd0ca199@gmx.de>
Date: Thu, 17 Dec 2026 11:16:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] efi_loader: prevent divide-by-zero in
 SetVirtualAddressMap()
To: =?UTF-8?Q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
References: <20261216-svam-v1-0-b8e61f600208@arm.com>
 <20261216-svam-v1-1-b8e61f600208@arm.com>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261216-svam-v1-1-b8e61f600208@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:3/lSr8iN1QPD0vmdZfFBmaC0lapH784gybZzCJptErTg7siSxRB
 pTAxan8hoZYa3WysECLgIb2sBlyLjxoTuBIW0dukHCQ32cAlf1GsrdhCXExENStvjYflklF
 Ndu4MyX6+tcKZNVHLvlKSv1hO0cr8bz8wa72+g3D5DKyJSn45GqoZkSSNeJfjzH0/wXEUYL
 Nm2a+kuuOBjkW1PvAaMCg==
UI-OutboundReport: notjunk:1;M01:P0:yoIK7O9j1r4=;R2VDbok+ngGYbxQJkCv9S3pMF3l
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 14:45, Vincent Stehl=C3=A9 wrote:
> The SetVirtualAddressMap() EFI function uses its DescriptorSize input
> parameter to divide MemoryMapSize before checking parameters validity.
> If DescriptorSize is zero, this can result in a divide-by-zero, which is
> undefined in C.
>=20
> Move the division after the parameters validation to prevent this.
>=20
> Signed-off-by: Vincent Stehl=C3=A9 <vincent.stehle@arm.com>
> Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>
> Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> Cc: Tom Rini <trini@konsulko.com>

Reviewed-by: Heinrich Schuchardt <xpyron.glpk@gmx.de>

> ---
>   lib/efi_loader/efi_runtime.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/lib/efi_loader/efi_runtime.c b/lib/efi_loader/efi_runtime.c
> index 73d4097464c..9ba90ab9bbd 100644
> --- a/lib/efi_loader/efi_runtime.c
> +++ b/lib/efi_loader/efi_runtime.c
> @@ -837,8 +837,7 @@ static efi_status_t EFIAPI efi_set_virtual_address_m=
ap(
>   			uint32_t descriptor_version,
>   			struct efi_mem_desc *virtmap)
>   {
> -	efi_uintn_t n =3D memory_map_size / descriptor_size;
> -	efi_uintn_t i;
> +	efi_uintn_t n, i;
>   	efi_status_t ret =3D EFI_INVALID_PARAMETER;
>   	int rt_code_sections =3D 0;
>   	struct efi_event *event;
> @@ -852,6 +851,7 @@ static efi_status_t EFIAPI efi_set_virtual_address_m=
ap(
>  =20
>   	efi_virtmap =3D virtmap;
>   	efi_descriptor_size =3D descriptor_size;
> +	n =3D memory_map_size / descriptor_size;
>   	efi_descriptor_count =3D n;
>  =20
>   	/*
>=20

