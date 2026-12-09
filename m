Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF8F606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 12:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CmiPAiA/;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bycRNIXO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 586FF4050A;
	Wed,  9 Dec 2026 12:42:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mm5invEQeCpQ; Wed,  9 Dec 2026 12:42:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 01B67404F8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796820172;
	b=R6Q7QH+7H5QBuDvZ+tKBdkIn1lBrEs0x3UIZvP1gDVYUY4m23a1H9eg704ZzFPVCqgei
	 a06K6jQK6nv8qLWqIooELK8ymCI6am+uX78/+hLNQsXArnhPATxT08ydPBGr20jzg4C1k
	 /pghuE3tE3iUW+cigRUpBxFrvu+kRnd1Arwa8Dni/TrPzElcbtKbo1n9kD97/Nv5X/128
	 H1WBNZYOLn7qBrLL+CxvSzNGoeQxwWfj0vMk5qY76J61g5WKznhCFuhHsUTJiDuQj2Aq3
	 1NWPUYeB9t6cdaaGuj2uiY6++hfDmPF86CWxZTlA3ycxzlG+XWrfCvQmVPKJ3GbIlRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796820172;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UFt4htWM9R6SHQxayw3IWL+M0bviuo2RMmNeA9ozhGc=;
	b=sWOoukWv2vzZR+V2+bqMLFaHLhto3kFmq41r1QXtpqd9YpMR+dUsFhHPzsoEnIdu8fwA
	 uywq5ENKw/zJTXASikuqy5nbP2vmoi6ER2LtJLa56K+7G/v9+TbEG3402sI79z17o6qTw
	 3WxFzlj9eT6GXCXsFdYZi1fjg4+9iCvKBskxMKXQ52v+cd3OYJvJi9hpdhKuvK7mxflVM
	 2x6o6acNTJFznLzw8neq1gB3PZiKyAhAv2vDk/Idc5SmkpGmDHAKjnrac+Jh/Nt/bntkF
	 K4X4Y5zU5Meiitd/gxn9EKwhkJ/VbEHvZqDuEDUHBTGifnT8S40t4XwT8G7EZE1DUOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796820172;
	bh=UFt4htWM9R6SHQxayw3IWL+M0bviuo2RMmNeA9ozhGc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CmiPAiA/k/6LtPbpj2g6khDSOPv56/NXhMewvyo+XP9x04a5vWuesHLU3BpqiWM6H
	 dHYMQbZLqlWnKu347S/iI8FsoTyYRlQV/Q07Q0QH7Z9hg318D5NRXM1ge4smQplyM6
	 VNmLflxSwJIGx79rXEU9j72LTTQ+K4TQ+D8UBcLeRoy+3G8M6a5iTt+3mGQn7LaX3e
	 N+pkgIiY6qeZCA7kg1sd/3Wt9r8GlmTfdWEEF85X2e/CEtdSwrVAdf7fEe9uVmLK3R
	 52djcd5yL086goAKMDDu7AkyiWqTdIYpKb81V2rdYs6px8aiGS0NockYw11A1/4d5G
	 JEayMPGMl2Klw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 01B67404F8;
	Wed,  9 Dec 2026 12:42:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C1D5317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 12:42:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3153E400FE
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 12:42:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gTHgPmxLhExt for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 12:42:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2F9F140076
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112f; helo=mail-yw1-x112f.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=bycRNIXO
Received: from mail-yw1-x112f.google.com (mail-yw1-x112f.google.com
 [IPv6:2607:f8b0:4864:20::112f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2F9F140076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 12:42:48 +0000 (UTC)
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b4d543b6b6so5770317b3.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 04:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796820167; x=1797424967;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UFt4htWM9R6SHQxayw3IWL+M0bviuo2RMmNeA9ozhGc=;
 b=bycRNIXOAuwGPGgFCgOwSt1xT5VcBQclyUUt+VprdP8JTlRbDGLVws+2t668qLA44A
 1Lml5s2S0dWzTAxAx4L2dbx1lonwYYuxd3QKPTY89+evyf5EiJ8SmHuqDLZb7RRIeNCD
 NiltNiycP+Oojm8V6+wgBh2JbOHWLBFFnAfA3MPvy2QaGKzg+U3ALHw1edzy54NO5/pw
 BrevcO5EQD+EP0kEYQAtVmI9YqtW8HZXMmMY/GsVZ+JezOcm0QaJBGGrujJAw/akk3FZ
 MaOlQ77ogOLJiU7impyssOsPfDPZPQLrnIW4/siaucQu9xXQxiTbGJOAOnFtfXVI2iSo
 nQUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796820167; x=1797424967;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UFt4htWM9R6SHQxayw3IWL+M0bviuo2RMmNeA9ozhGc=;
 b=zbsFI4eAuOWgh/ZIGK7LTO+OoDICdvuQIsV67aEXniGyQAurpmXFYJbvBIifoK7msg
 j6C0gEUvODz5zshkJaBuITC2YFlj8F8dZJ9A4mJa9MoMK+fpkLvPc30+8ItyY4xl5LqU
 8ETTHkAVO9eBu+5D6Er977tFI2CwHao4Q8a57NBSSUoXzUbwI3cfCQRl9AiOysaGU3Ec
 IcvNqBB6xHg+HsX63PZLmEP62GrdYF05DEwrhQL60uWpR4bey414BnhieS9mvlz6h8k6
 JbacgDWJnnxVMYxjkP7Uj+0/+AQynmbqAZu8F7c8E8CA4hdLKotRFTnuM+oGbtEt6ciy
 Xcow==
X-Gm-Message-State: APuU4Z/mtRwgKoMkgci0c4U1J7+RsearKNtkSDeuAxaLPWm4Cwu71Nd8
 rX0wdbPKJEXPZpEQRisyiBocpVLT0w2p0tRzCQlWz/xdBudBoWys43L9AWu9eRF8Y8Gu0cBNrj9
 h7a2c91EEg9oJwC/1uCvtmI1tblkuaOgUlIH6vbiGaQ==
X-Gm-Gg: AZFdTZeGs5zsT3149yyPDFj6fZt6hmL1aM1mKHdzVEx65IZhlWI4NxanwFvVnVUn4DU
 7F3n5/Ln2H02BVO8Pr9T1mQ14TTrjeQ7QdaIJD6IOSErLmFHRu4T01GBzzFLLs9C8IIoQQUgoX8
 OkkhO2dT3BRw5m2IhTmdkHfm/A+lhPCYOmoGu/AdPvqSHyaiilxojyuxIbXR0/5Hf5+9rUfCb1u
 X6KOytAnyELEAZ+55QuRzOfAnfTYr9PwnRNrCurcfl7PWrgoE5WE/FZThtXTs7T0W0l0LQae8nE
 /bg2N5/1XvKVNeYyoId41d1+9+D7Glg0lZlO/qWiDQEj8FXiAP4VgGGvwowFAYrGQ1BVW8jyifj
 OzSeEyP4RdwXL1KxRJGf5XADcHM0b9wkCjkzYkAe/RVb1sZdhsaRM9lqaRnM3EgCWQ+HxKilE0r
 29efh6S7Stuv8dpPRHb7k+3fHT0F7tR1pFGpGV0GmL3uIu1uYpN29G0rWVIbqOfPTo3KhlLtvb0
 /gTVu4VvbMAHMTjSAtRFpin8OLl8yHrdnIwC0WZPsqzuvkh0KAXZ9bSfhKGA1g/t1hskgwgr8y1
 TfcJnpcSfO1WQnlsvZR/FFjxy8mR/CL24CJt5xPrsx644aLx29BvWcmSEXPuscUt5NTV9oVvkdp
 Jup6V4QKdyKda2yDVuFzW9L6gk9DHXSygY5wfRI1VHoJUiOSnOwCaNJmw/WUM9dhC/sR8somsbU
 RNfHqmTXwBRKVnY5WNLvJRMM62HOUKXRPuu9mUoGgWNF5m59TNZx7GfcaJ0uj3CAWMrq1E
X-Received: by 2002:a05:690c:e251:20b0:8b3:8d8:e997 with SMTP id
 00721157ae682-8b735b40d23mr6557227b3.81.1796820167394; Wed, 09 Dec 2026
 04:42:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261115-mkeficapsule-v2-0-9fe141b2cc7c@oss.qualcomm.com>
 <20261115-mkeficapsule-v2-1-9fe141b2cc7c@oss.qualcomm.com>
In-Reply-To: <20261115-mkeficapsule-v2-1-9fe141b2cc7c@oss.qualcomm.com>
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Date: Wed, 9 Dec 2026 14:42:10 +0200
X-Gm-Features: Aa3M54rPkAslXLqNWVRL1U0iuGZcwQLZKYx7B2s7-QgRfs7d3mm3IDVBm4Sz2GE
Message-ID: <CAC_iWj+buGB1cPcuRQ6ZKG9APJ9oZrEueU_iFi11_oMRstahvg@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] tools: mkeficapsule: Add multi-payload capsule
 creation API
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, Simon Glass <sjg@chromium.org>, 
 Sughosh Ganu <sughosh.ganu@arm.com>, Peng Fan <peng.fan@nxp.com>, 
 Daniel Golle <daniel@makrotopia.org>, Vincent Jardin <vjardin@free.fr>, 
 Peter Robinson <pbrobinson@gmail.com>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

[...]
> +               /* Add FMP payload header if fw_version is specified */
> +               if (params->fmp.have_header) {
> +                       uint8_t *new_data = malloc(payload_sizes[i] + sizeof(payload_header));
> +
> +                       if (!new_data) {
> +                               fprintf(stderr, "Failed to allocate memory for FMP header\n");
> +                               goto err;
> +                       }
> +
> +                       payload_header.signature = FMP_PAYLOAD_HDR_SIGNATURE;
> +                       payload_header.header_size = sizeof(payload_header);
> +                       payload_header.fw_version = params->fmp.fw_version;
> +                       payload_header.lowest_supported_version = 0;
> +
> +                       memcpy(new_data, &payload_header, sizeof(payload_header));
> +                       memcpy(new_data + sizeof(payload_header), payload_data[i],
> +                              payload_sizes[i]);
> +
> +                       free(payload_data[i]);
> +                       payload_data[i] = new_data;
> +                       payload_sizes[i] += sizeof(payload_header);
> +               }
> +
> +               /* Sign the payload if a private key and certificate are given */
> +               if (params->privkey_file && params->cert_file) {
> +                       auth_contexts[i].key_file = params->privkey_file;
> +                       auth_contexts[i].cert_file = params->cert_file;
> +                       auth_contexts[i].auth.monotonic_count = params->monotonic_count;
> +                       auth_contexts[i].image_data = payload_data[i];
> +                       auth_contexts[i].image_size = payload_sizes[i];
> +
> +                       if (create_auth_data(&auth_contexts[i])) {
> +                               fprintf(stderr, "Signing payload %s failed\n",
> +                                       params->input_file);
> +                               goto err;
> +                       }

Creating a mix of signed and unsigned payloads is not supported by
u-boot. Also creating a mix of different signatures is also not
supported. Why should we complicate the tool to do that ?

> +               }
> +       }
> +
> +       /* Calculate offsets for each image */
> +       offset = sizeof(capsule) + params_array->count * sizeof(uint64_t);
> +       for (i = 0; i < params_array->count; i++) {
> +               offsets[i] = offset;
> +               offset += sizeof(image_headers[i]) + payload_sizes[i];
> +               if (auth_contexts[i].sig_size)
> +                       offset += sizeof(auth_contexts[i].auth) + auth_contexts[i].sig_size;
> +       }
> +
> +       /* Calculate total capsule size */
> +       capsule_size = sizeof(header) + offset;
> +
> +       /* Open output file */
> +       f = fopen(path, "w");
> +       if (!f) {
> +               fprintf(stderr, "Cannot open %s\n", path);
> +               goto err;
> +       }
> +
> +       /* Write capsule header */
> +       header.capsule_guid = efi_guid_fm_capsule;
> +       header.header_size = sizeof(header);
> +       header.flags = CAPSULE_FLAGS_PERSIST_ACROSS_RESET;
> +       for (i = 0; i < params_array->count; i++)
> +               header.flags |= params_array->params[i]->oemflags;

oemflags is for the entire capsule, not a per payload one.

> +       header.capsule_image_size = capsule_size;
> +
> +       if (write_capsule_file(f, &header, sizeof(header), "Capsule header"))
> +               goto err;
> +
> +       /* Write firmware management capsule header */
> +       capsule.version = 0x00000001;
> +       capsule.embedded_driver_count = 0;
> +       capsule.payload_item_count = params_array->count;
[...]

Thanks
/Ilias
