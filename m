Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC326606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 11:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NHc69PEA;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ksvHHJkI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C618180F5F;
	Sun, 13 Dec 2026 11:54:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PhgHeE2B27ZC; Sun, 13 Dec 2026 11:54:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6A03D80EE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797162861;
	b=f3dHIzDg4EH4dr9krlDURyNdIOs1x5SInlwuN/8h0t8Edn1I0Y2EVl5SoY7yVMMm7dJ3
	 AWk4x0LPMAouCD80dfNv6mpfblNXlo6AxyBI3cc/GGDnGM25aCdak4Up/GQBgNR2j93yu
	 FfDJyuylgBO00+jWPJfupHL/ZY00Zs0T+rPdOpc8uDiWQdIs+QHuuFzOMmMBIPPmf/CvR
	 zIWBwNtMhgbnO5gzbySvZJ7bKA6pAWgXq7gyY/P2rRUwYdzT/sdRTpwK1GHObbK2og8nR
	 kRFRPRW8PI0GeigAm+pvXlu12/z9KDFSlmg+Cr7JRE4wydYpjSPdhB4JeNPrnLLt75A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797162861;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=akIZi6SAyTjYNiNQ5P7pTnwVUrhnrC6bMdj+u7a42WQ=;
	b=q6/hvYieOnmkwnekG6k91/wuSbvLdVqxnH1kBztADzETApd9ICjjgHSzwdt0ibEcIv8q
	 ncs0ixMyjuheE9AYW6Qqg12t3bld2v0enJftq/YzKNeD6aYok77m8kWpmkKNiQIV9OjYf
	 DTYTpIn4fRAm/mVQoBUPEFWOJ04N6ykjI1vXO++zn2sm9fcQlTAgVWKY1FTdrFyfj/WIp
	 0fCcBRMNjEBbDMi9hb3zQGw/FqqQb41LtWUZ5JfSQ774XhvlQbwCgyhE8zUP3YU7cwUTV
	 IZYDojnCLd5IZDl9Zo4hee+oGbQJ1CaV7Yz5kri/Ts63YQCicELi1UkkJ+L6Ea1OKvw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797162861;
	bh=akIZi6SAyTjYNiNQ5P7pTnwVUrhnrC6bMdj+u7a42WQ=;
	h=From:Date:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NHc69PEAf80XwVV2Goif1d9BTAHBj6KiVlYedYjxkFtA7DJx5kbglkK31Xw2DD3fS
	 57cBMawpDZ3srMcB6VRAH9j4pHHboLo80veImosVJ149oseFaLZILZNcD2U8NkUCjZ
	 UEEXG/uXhkzZi+8XgEKiLT4UFRVHGyL+1YI6rpP+CGMIuPvR+85R4hU+saPP297FLr
	 lrbpJUiZ5wXPXOAcLEGDk3fM5cz9dNIQyRBaPO+yCpLJ608MoGFtRKYKEI7ds8mZ12
	 hGvp+RV11NMcZK00egrn2o48bRU+an7Cfh7YBrWxDc96KJHqMVMzUwf60gZACz5hN5
	 WWSe187KPOAPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A03D80EE8;
	Sun, 13 Dec 2026 11:54:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 079214AB
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 11:54:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E1E19406E0
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 11:54:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zMRDIN9okdcu for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 11:54:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB539406D8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=ksvHHJkI
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AB539406D8
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 11:54:16 +0000 (UTC)
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 588E73F1B8
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 11:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797162854;
 bh=akIZi6SAyTjYNiNQ5P7pTnwVUrhnrC6bMdj+u7a42WQ=;
 h=From:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 In-Reply-To:Content-Type;
 b=ksvHHJkIBdHmis3a520uJBp+zySEIC1N6ym2gSZIOinxmaWRIA7BYyfhjHatHLxcQ
 2w8f5mIStZyTNB8GGeqwrp/eMihtJJ1t01tzOBy5zcDxQtX1Ar64IY6ofahPaIVx1A
 H3QSPqrw54xWMIiRFTQNKuF4aeS+Ot4pzlDh54NCHMu/iByCmkzYatX3gsNruWKsrT
 Xpb6DX0rKzBIicgIvfU+6vHlSM8GPwlgfW+YQnA2OFV4ZpK1i52BCA/TmJgLKC33jI
 3gMks7EG/m5MVTyCkFMrAhlrbGD/uenEnWA8sEYZTER7KkfxfHzqYAuEyffb+vDv1t
 DCEoaU8fY7Q+jIDzg72D4WbuZmiu0KCuwxO2vIEOw/9M4iGI3JSI/Jz/wiRT+cn8i8
 BHsmLKvkIYw2oDuSwfSvSw4EXVQ8IvgdfyN62or6zQCWcrhTGy2/2SuyV6eJj6L2gv
 YxiCTygBi9I6YHFqO7PoI34VoYzFuTLmlm9Fkm3AgGuLgImyh7EWKN2aT4zAnIJ7+x
 PFRuDYaMLD3i0PAAoZfgwtk9eJDkRcpSPQiMvPFyqKFpEPeIqqDuIc2BVa1ISHuEft
 h0UWskgVTVpUEEJQj2yuAKOT0e1EaJIPBtDLQ9FFfgJ1jv66vovqi4aJRNE+K0m/oZ
 IiJqSftS3H0zUQke9IQFOvMQ=
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4a0284121c6so24737315e9.3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 03:54:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797162854; x=1797767654;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=akIZi6SAyTjYNiNQ5P7pTnwVUrhnrC6bMdj+u7a42WQ=;
 b=WOk330nUuM4uu6WRU6Oomt9UhLlAX8GfI5BjvIt8idO8OWxf47/Szg/Txa6S7OC5k9
 XzZD6TnghzxuK2AimaIUyCM271uce1jChTsNwfIhR53m4MRhsSLMyCrogmU/ln+BD1wo
 o0uvyV6+51hr8KPqEFBILoxJcslRiwMjnUJ3E2a0l5mfZnJRY71UxtiDzhFweCJ1qFYo
 m3Cd3ebbvASqEtqAbkoHcLZwzvabKDzMcxYaJGbwRTBT2+MFD4oztFsSqcMKh7oIcL7U
 AXqFR44GcoPEXVuwz62r3M5dIO3oiM/U67IcKmUi2VaR21QMVLgYApTpHLBvLoTxBeAS
 tbkw==
X-Forwarded-Encrypted: i=1;
 AL+hErHMMxK51/0rt3hsjqiki7hWWuzJlpOD3lFAOGvtNWG6FAWvZTZ3BaICn27p6RendhTcDBeojxM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z83QJlYcmRW8TKLads7UiTOLlBvsxprUSRJ06ZuFI9Ysp008tcU
 Q4HOYZDg/OzHFnyJnqxfHYEo8eNFw/CpCWnkzXw1SJrCDF0DqLrNg2v+ap+8u2wrhNdzAXw7aaj
 qPJpPtptLMzgDSeyYJ57d3CPwdRVtX5gI9dKUXcKWIhpUgeyrwDSa6XoSiFQBOm9XIbjpVwIF4r
 mKD2PF4862WA==
X-Gm-Gg: AZFdTZe1j411Rq2mSMPM+notvKdQ9rTD/0EZ6Pedye79W8bi5o23fjQiN+lOaJT1S/l
 WxWLu4Wck53CChpC33GGqT+Dp5Cj+kBWmiwS9P40YBoY0PtFaGCGp5H32PinvOFtCEQyQ8I9XgZ
 gYLmFGePhKnl8CZdpl6VheGglm0zDyz8hzFi9xya7yny3A0OC51pt2FY1qGffldaWUDTfKwNKzz
 HtfPLnUZzGTZL4SwwYKN8YYUoPbdQPgCKSS5c5sxBcuKfKWq5/1k4hzleQ35tz4hqz/t1do2Lvs
 lpCHDwILI+Sw81eZd6mJOqUQNYIV++SnIWhbPla2pMHl+a2se+N+2hv94hfatRe3VFc5mrSJN56
 4eC4FJT8hq6Nh9US4cHksFKda+mhpqlyZ+vPd38sKnkO4Ta78/gr6Q3dQOYo2FMenP37PNOJTri
 zSobez2ZlNe+DYAizVOO95Xe9t969bOsp5y7f30spU20ukkK75tAs9EY6Z
X-Received: by 2002:a05:600c:3b18:b0:4bc:ae4:81f3 with SMTP id
 5b1f17b1804b1-4bc368dfe08mr61443125e9.32.1797162853799; 
 Sun, 13 Dec 2026 03:54:13 -0800 (PST)
X-Received: by 2002:a05:600c:3b18:b0:4bc:ae4:81f3 with SMTP id
 5b1f17b1804b1-4bc368dfe08mr61442875e9.32.1797162853424; 
 Sun, 13 Dec 2026 03:54:13 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:34b3:4939:d665:d4d2?
 ([2a02:908:1242:30e0:34b3:4939:d665:d4d2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4d8dacsm167642785e9.15.2026.12.13.03.54.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 03:54:12 -0800 (PST)
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
X-Google-Original-From: Heinrich Schuchardt <xypron.debian@gmx.de>
Message-ID: <497e4011-3533-477b-8911-479c8909b269@gmx.de>
Date: Sun, 13 Dec 2026 12:54:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] efi_loader: firmware: track last attempt status for
 ESRT reporting
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Tom Rini
 <trini@konsulko.com>, =?UTF-8?Q?Vincent_Stehl=C3=A9?=
 <vincent.stehle@arm.com>, Aristo Chen <aristo.chen@canonical.com>,
 u-boot@lists.u-boot-project.org
References: <20261114-efi-esrt-last-attempt-v2-1-f47a430a6917@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261114-efi-esrt-last-attempt-v2-1-f47a430a6917@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/14/26 10:02, Balaji Selvanathan wrote:
> The last_attempt_version and last_attempt_status fields in struct
> fmp_state are never populated, so the ESRT last-attempt
> information exposed to the OS stayed at its boot-time defaults
> regardless of what happened during an update.
> 
> Add efi_firmware_set_last_attempt() function to record the last
> attempted version and status. And add efi_firmware_record_attempt()
> function, which uses efi_firmware_set_last_attempt to record the last
> attempt version and status and then calls
> efi_firmware_set_fmp_state_var to set FmpState variable with
> recorded values.
> 
> Call efi_firmware_record_attempt() in efi_firmware_raw_set_image() and
> efi_firmware_fit_set_image() at every point where the update can fail
> and on success. A query of ESRT then reflects the outcome of the last
> attempt instead of stale boot-time values.
> 
> Also, fw_version is now only advanced on a successful update so a failed
> attempt does not overwrite the recorded good version.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

Hello Balaji,

Unfortunately this patch does neither apply to origin/master nor to 
origin/next cleanly. Could you, please, rebase it on origin/next as we 
are quite late in the cycle.

Best regards

Heinrich

> ---
> Changes in v2:
> - Describe the last_attempt_version/last_attempt_status fields and the
>    efi_firmware_set_last_attempt() parameters
> - Track last attempt for FIT capsules as well as RAW ones, via a new
>    efi_firmware_record_attempt() function
> - Merge "track last attempt status for ESRT reporting" and "add last
>    attempt tracking for RAW capsules" into a single patch
> - Move "Extract FW version even on authentication failure" and
>    "efidebug capsule images" out into separate standalone series
> - Link to v1: https://lore.kernel.org/r/20260813-efi-esrt-last-attempt-v1-0-3be172f47d9d@oss.qualcomm.com
> ---
>   lib/efi_loader/efi_firmware.c | 146 +++++++++++++++++++++++++++++++++++-------
>   1 file changed, 123 insertions(+), 23 deletions(-)
> 
> diff --git a/lib/efi_loader/efi_firmware.c b/lib/efi_loader/efi_firmware.c
> index b41969c70fd..887acf453d7 100644
> --- a/lib/efi_loader/efi_firmware.c
> +++ b/lib/efi_loader/efi_firmware.c
> @@ -47,14 +47,17 @@ struct fmp_payload_header {
>    *
>    * @fw_version:			Firmware versions used
>    * @lowest_supported_version:	Lowest supported version
> - * @last_attempt_version:	Last attempt version
> - * @last_attempt_status:	Last attempt status
> + * @last_attempt_version:	Firmware version of the last attempted capsule
> + *				update
> + * @last_attempt_status:	Result of the last attempted capsule update, one
> + *				of the LAST_ATTEMPT_STATUS_* values defined in
> + *				include/efi_api.h
>    */
>   struct fmp_state {
>   	u32 fw_version;
>   	u32 lowest_supported_version; /* not used */
> -	u32 last_attempt_version; /* not used */
> -	u32 last_attempt_status; /* not used */
> +	u32 last_attempt_version;
> +	u32 last_attempt_status;
>   };
>   
>   /**
> @@ -190,6 +193,50 @@ static void efi_firmware_get_lsv_from_dtb(u8 image_index,
>   	}
>   }
>   
> +/**
> + * efi_firmware_set_last_attempt - set last attempt information
> + * @state:		Pointer to fmp state
> + * @attempt_version:	Firmware version of the last attempted capsule update
> + * @attempt_status:	Result of the attempt, one of the LAST_ATTEMPT_STATUS_*
> + *			values defined in include/efi_api.h
> + *
> + * Set the last attempt version and status in the fmp_state structure.
> + */
> +static void efi_firmware_set_last_attempt(struct fmp_state *state,
> +					  u32 attempt_version,
> +					  u32 attempt_status)
> +{
> +	state->last_attempt_version = attempt_version;
> +	state->last_attempt_status = attempt_status;
> +}
> +
> +/**
> + * efi_firmware_map_error_to_status - map internal errors to UEFI status codes
> + * @error:	Internal error code
> + *
> + * Map U-Boot internal error codes to UEFI-compliant last attempt status codes.
> + *
> + * Return: UEFI last attempt status code
> + */
> +static u32 efi_firmware_map_error_to_status(efi_status_t error)
> +{
> +	switch (error) {
> +	case EFI_SUCCESS:
> +		return LAST_ATTEMPT_STATUS_SUCCESS;
> +	case EFI_OUT_OF_RESOURCES:
> +		return LAST_ATTEMPT_STATUS_ERROR_INSUFFICIENT_RESOURCES;
> +	case EFI_INVALID_PARAMETER:
> +		return LAST_ATTEMPT_STATUS_ERROR_INCORRECT_VERSION;
> +	case EFI_SECURITY_VIOLATION:
> +		return LAST_ATTEMPT_STATUS_ERROR_AUTH_ERROR;
> +	case EFI_UNSUPPORTED:
> +		return LAST_ATTEMPT_STATUS_ERROR_INVALID_FORMAT;
> +	case EFI_DEVICE_ERROR:
> +	default:
> +		return LAST_ATTEMPT_STATUS_ERROR_UNSUCCESSFUL;
> +	}
> +}
> +
>   /**
>    * efi_firmware_fill_version_info - fill the version information
>    * @image_info:		Image information
> @@ -237,8 +284,15 @@ void efi_firmware_fill_version_info(struct efi_firmware_image_descriptor *image_
>   
>   	ret = efi_get_variable_int(varname, &fw_array->image_type_id,
>   				   NULL, &size, var_state, NULL);
> -	if (ret == EFI_SUCCESS && expected_size == size)
> +	if (ret == EFI_SUCCESS && expected_size == size) {
>   		image_info->version = var_state[active_index].fw_version;
> +		image_info->last_attempt_version = var_state[active_index].last_attempt_version;
> +		image_info->last_attempt_status = var_state[active_index].last_attempt_status;
> +	} else {
> +		/* Default values if no previous state exists */
> +		image_info->last_attempt_version = 0;
> +		image_info->last_attempt_status = LAST_ATTEMPT_STATUS_SUCCESS;
> +	}
>   
>   	free(var_state);
>   }
> @@ -427,6 +481,10 @@ efi_status_t efi_firmware_capsule_authenticate(const void **p_image,
>    * @image_index:	image index
>    *
>    * Update the FmpStateXXXX variable with the firmware update state.
> + * On successful update (last_attempt_status == LAST_ATTEMPT_STATUS_SUCCESS),
> + * updates fw_version to the new version.
> + * On failed update, preserves the old fw_version.
> + * Always updates last_attempt_version and last_attempt_status.
>    *
>    * Return:		status code
>    */
> @@ -471,11 +529,19 @@ efi_status_t efi_firmware_set_fmp_state_var(struct fmp_state *state, u8 image_in
>   		memset(var_state, 0, num_banks * sizeof(*var_state));
>   
>   	/*
> -	 * Only the fw_version is set here.
> +	 * Set fw_version and last attempt information.
>   	 * lowest_supported_version in FmpState variable is ignored since
>   	 * it can be tampered if the file based EFI variable storage is used.
> +	 *
> +	 * Only update fw_version if the update succeeded.
> +	 * On failure, preserve the old fw_version to maintain accurate ESRT state.
>   	 */
> -	var_state[update_bank].fw_version = state->fw_version;
> +	if (state->last_attempt_status == LAST_ATTEMPT_STATUS_SUCCESS)
> +		var_state[update_bank].fw_version = state->fw_version;
> +	/* else: keep existing fw_version (don't update on failure) */
> +
> +	var_state[update_bank].last_attempt_version = state->last_attempt_version;
> +	var_state[update_bank].last_attempt_status = state->last_attempt_status;
>   
>   	size = num_banks * sizeof(*var_state);
>   	ret = efi_set_variable_int(varname, image_type_id,
> @@ -490,6 +556,28 @@ efi_status_t efi_firmware_set_fmp_state_var(struct fmp_state *state, u8 image_in
>   	return ret;
>   }
>   
> +/**
> + * efi_firmware_record_attempt - record the outcome of a capsule update attempt
> + * @state:		Pointer to fmp state
> + * @image_index:	Image index
> + * @status:		Result of the update attempt
> + *
> + * Map @status to a LAST_ATTEMPT_STATUS_* value, store it in @state together
> + * with the attempted firmware version and update the FmpStateXXXX variable.
> + *
> + * Return:		@status, so that callers can return it directly
> + */
> +static efi_status_t efi_firmware_record_attempt(struct fmp_state *state,
> +						u8 image_index,
> +						efi_status_t status)
> +{
> +	efi_firmware_set_last_attempt(state, state->fw_version,
> +				      efi_firmware_map_error_to_status(status));
> +	efi_firmware_set_fmp_state_var(state, image_index);
> +
> +	return status;
> +}
> +
>   /**
>    * efi_firmware_get_fw_version - get fw_version from FMP payload header
>    * @p_image:		Pointer to new image
> @@ -662,27 +750,33 @@ efi_status_t EFIAPI efi_firmware_fit_set_image(
>   	status = efi_firmware_verify_image(&image, &image_size, image_index,
>   					   &state);
>   	if (status != EFI_SUCCESS)
> -		return EFI_EXIT(status);
> +		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
> +							    status));
>   
>   	orig_dfu_env = env_get("dfu_alt_info");
>   	if (orig_dfu_env) {
>   		orig_dfu_env = strdup(orig_dfu_env);
>   		if (!orig_dfu_env) {
>   			log_err("strdup() failed!\n");
> -			return EFI_EXIT(EFI_OUT_OF_RESOURCES);
> +			return EFI_EXIT(efi_firmware_record_attempt(&state,
> +								    image_index,
> +								    EFI_OUT_OF_RESOURCES));
>   		}
>   	}
>   	if (env_set("dfu_alt_info", update_info.dfu_string)) {
>   		log_err("Unable to set env variable \"dfu_alt_info\"!\n");
>   		free(orig_dfu_env);
> -		return EFI_EXIT(EFI_DEVICE_ERROR);
> +		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
> +							    EFI_DEVICE_ERROR));
>   	}
>   
>   	/* Make sure the update fitImage is properly aligned to 8-bytes */
>   	if (!IS_ALIGNED((uintptr_t)image, 8)) {
>   		img = memalign(8, image_size);
>   		if (!img)
> -			return EFI_EXIT(EFI_BAD_BUFFER_SIZE);
> +			return EFI_EXIT(efi_firmware_record_attempt(&state,
> +								    image_index,
> +								    EFI_BAD_BUFFER_SIZE));
>   		memcpy(img, image, image_size);
>   	} else {
>   		img = (void *)image;
> @@ -699,11 +793,11 @@ efi_status_t EFIAPI efi_firmware_fit_set_image(
>   	free(orig_dfu_env);
>   
>   	if (ret)
> -		return EFI_EXIT(EFI_DEVICE_ERROR);
> -
> -	efi_firmware_set_fmp_state_var(&state, image_index);
> +		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
> +							    EFI_DEVICE_ERROR));
>   
> -	return EFI_EXIT(EFI_SUCCESS);
> +	return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
> +						    EFI_SUCCESS));
>   }
>   
>   const struct efi_firmware_management_protocol efi_fmp_fit = {
> @@ -763,7 +857,8 @@ efi_status_t EFIAPI efi_firmware_raw_set_image(
>   	status = efi_firmware_verify_image(&image, &image_size, image_index,
>   					   &state);
>   	if (status != EFI_SUCCESS)
> -		return EFI_EXIT(status);
> +		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
> +							    status));
>   
>   	/*
>   	 * dfu_alt_num is assigned from 0 while image_index starts from 1.
> @@ -779,7 +874,9 @@ efi_status_t EFIAPI efi_firmware_raw_set_image(
>   		ret = fwu_get_dfu_alt_num(image_index, &dfu_alt_num);
>   		if (ret) {
>   			log_debug("Unable to get FWU image_index\n");
> -			return EFI_EXIT(EFI_DEVICE_ERROR);
> +			return EFI_EXIT(efi_firmware_record_attempt(&state,
> +								    image_index,
> +								    EFI_DEVICE_ERROR));
>   		}
>   	}
>   
> @@ -788,13 +885,16 @@ efi_status_t EFIAPI efi_firmware_raw_set_image(
>   		orig_dfu_env = strdup(orig_dfu_env);
>   		if (!orig_dfu_env) {
>   			log_err("strdup() failed!\n");
> -			return EFI_EXIT(EFI_OUT_OF_RESOURCES);
> +			return EFI_EXIT(efi_firmware_record_attempt(&state,
> +								    image_index,
> +								    EFI_OUT_OF_RESOURCES));
>   		}
>   	}
>   	if (env_set("dfu_alt_info", update_info.dfu_string)) {
>   		log_err("Unable to set env variable \"dfu_alt_info\"!\n");
>   		free(orig_dfu_env);
> -		return EFI_EXIT(EFI_DEVICE_ERROR);
> +		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
> +							    EFI_DEVICE_ERROR));
>   	}
>   
>   	ret = dfu_write_by_alt(dfu_alt_num, (void *)image, image_size,
> @@ -806,11 +906,11 @@ efi_status_t EFIAPI efi_firmware_raw_set_image(
>   	free(orig_dfu_env);
>   
>   	if (ret)
> -		return EFI_EXIT(EFI_DEVICE_ERROR);
> -
> -	efi_firmware_set_fmp_state_var(&state, image_index);
> +		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
> +							    EFI_DEVICE_ERROR));
>   
> -	return EFI_EXIT(EFI_SUCCESS);
> +	return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
> +						    EFI_SUCCESS));
>   }
>   
>   const struct efi_firmware_management_protocol efi_fmp_raw = {
> 
> ---
> base-commit: 36c377b9859ffb53eb1e39ea31e8d96d1e0fe1e5
> change-id: 20260811-efi-esrt-last-attempt-62a10e7807f2
> 
> Best regards,

