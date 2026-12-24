Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E864B606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YLBlNmIu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxQYkkhD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B34C460BC2;
	Thu, 24 Dec 2026 15:02:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4VDSaQfMDolA; Thu, 24 Dec 2026 15:02:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 736C660B6C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124550;
	b=MU+W06qvSVV7vUkEGzieymfC0BS6/wBnTH3qINQOtZl/hQpnd1joNh7DCI9VVsSj+aVz
	 Lqw6bxW1WeKXaJEdF+T6Rbi9HbfFI3FRTUf0XCjVMOGTRnsRk6Dk8orSvqvSxXF93w9RH
	 xRMd8Jg0UCc1CSqH8JKfdYdk1+gL583kE64F1EbHNeo4Eu+A+ScxUC46fjC9U6HoY0o1f
	 GHqmYsZ7Ya7KHtvxkGdj9TSrLbrWpj82wQwh3hIfIsfutQwfGMhcXHoGy3EB3vFlJD47u
	 KWZ2PWvgkquMsXdYgPCdEUkJafwHtX8JTuAprNjURMKa/I9VEiQ9KzBgYRcLVBS+Drw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124550;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oXCZTn8xsB911DVWeR+SMPLIkLTh/dkZHFpeQSyjmHs=;
	b=Tmnuy45PPxZ1xn22hCvC6/AiRzI9RplwiXMdY+BDeXpGVB0mZOU8RLd7fWzsUl019RDm
	 6cPAnyh/a80Ovju81NZa1+NSyu+TiP0C/OaJ04c4uQRcRa4orW/cejXo8nyOnvKVbaE8m
	 V3RC6u3J+DCSpbmYv3RP/3cY0YR74skZkZAD4ah0LhkTL1zIWyutijCsD8pjuasQkgUZn
	 qajnDsFxf3J+rak4Q6X0i3xBH6z/aq2E0VE+8W6UygggV/MoZLKiC8viFFb2pqCfSnCjt
	 NJKsED5SzwvlafAIKv8ztHiOrS/8ZfQtE9ac456WsyW33DJFQoSKld4Q4CetjuOFnsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124550;
	bh=oXCZTn8xsB911DVWeR+SMPLIkLTh/dkZHFpeQSyjmHs=;
	h=In-Reply-To:References:From:Date:Subject:To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YLBlNmIuBr86TFW4jHejlroIJGISvhldxuF6TrwGxVi7b7Q35AAHcJdFgttee+VUd
	 NzHAZU/MPpGDPpNSqLpar8AmmCRmt/31jc44kE53ly+cqLbpiVGdMGIYt8/+bu9i1l
	 x2r+IS1myQgf5rAMX+TWuLn0rQVKmzJr3DhW0bHkb92+qjZxucj4pESuIq0l4rMlxe
	 mZaGIvtrLXS5/FftapbaHsX6gk27ZxsHII9gjqXf94PBJ8JHU6/tGqB81xahaIHojY
	 kol2XyZijF2eZi4ueaqBRljJ/KqzghsFrjYcTa1ig57YloHr55PB3vCCxz6w8DOolz
	 KBNqQ7EvfIeLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 736C660B6C;
	Thu, 24 Dec 2026 15:02:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4017E6C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:12:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2627640CF9
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:12:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wboUOVoiCfR5 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:12:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EFFAD40C27
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=anhtuanpm3939@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qxQYkkhD
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EFFAD40C27
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:11:59 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 16FA3847DD; Thu, 24 Dec 2026 08:11:57 +0100 (CET)
Received: from mail-qv1-xf36.google.com (mail-qv1-xf36.google.com
 [IPv6:2607:f8b0:4864:20::f36])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id EA7E98056B
 for <u-boot@lists.denx.de>; Thu, 24 Dec 2026 08:11:49 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=anhtuanpm3939@gmail.com
Received: by mail-qv1-xf36.google.com with SMTP id
 6a1803df08f44-926556efd5eso16843626d6.2
 for <u-boot@lists.denx.de>; Wed, 23 Dec 2026 23:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798096308; x=1798701108; darn=lists.denx.de;
 h=content-type:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oXCZTn8xsB911DVWeR+SMPLIkLTh/dkZHFpeQSyjmHs=;
 b=qxQYkkhDV3pP4CJOyM+jqac7QMXeeUgoL2rs8u+/rBEGibV+ixEXzdBOcdOLpfn1wR
 V+RtmcDVP4xqcVcP1YirAOzEo2xTz4CDWq7kjPKZibdWLDQLVv4J5/qNk2u58bAmyJxo
 qmO3RoBwC6urpVD5umP2eNpGPM4MomQFqlYihTVvTx2lTQkb2KBtt73TvI0r+alOk03E
 FyP2RObptquRCiwpMYMSLOkx0RWvqBQDMl+4m9pd+7tnwRAYauBmP8dnWckATde/PkDQ
 b/dwRd/hYHXOgB/xQZZGWGeQPJSv7+oPRmHDQFwkAykOTStLscv3WlxE4XwR8IZZP6Gg
 VTNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798096308; x=1798701108;
 h=content-type:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oXCZTn8xsB911DVWeR+SMPLIkLTh/dkZHFpeQSyjmHs=;
 b=zjpW6/J9vLOpyPPV4mHI2/GD+BFpBxQCOr939eR0jPUZQ5N3/LvABQDSojlGLFcYG7
 NmUNV2tazxJXM7Pj7Mi/2/Rw7HJ87GrXAkJGu7uscXYy2yMLZQ8lr/rdS7dBWMIHFybL
 AUPl7lAKN6r+VGyeJ5XFTNJgf3jB9lpHINm78P3oPYS3ztO7wnskppYkRRH4KLbjrE+r
 RUFt8BrUrXiwfPsM9JzWj3O/ds0Abfu6bfT4VuMT4bANNioQL3LYA2iAxqmtEkI+k+HJ
 kbmvf3Degj+s3okbLJr3MaLnzc+B3cfYvyj0FyRaGhecaz667a3jsFNXp339DBcou/6F
 1QMg==
X-Forwarded-Encrypted: i=1;
 AL+hErHQBqjd3G+M6TBs8Fa93nlcU39f0NkY5TZS2mD5KZtpiufV9X+ojHZKeEyw3B9gmxCSI2qQcCU=@lists.denx.de
X-Gm-Message-State: AB4q+uECRk4N9U1m/uDChTx0E7K8amVcKLPmbhRDzqQ3Y6Jzs+eTS/PW
 4RRaAegiQ8U8Gu1C8yIVgVH9usHRYiyzHeoyy102SycZY6ZYoaJ0tmBVG28oNi9Smf1ERDpzEi5
 MTZ+H+IY6rjztRB9PqVyq3anxqXuvJfg=
X-Gm-Gg: AZFdTZeJJLg8khmD+KbglkXCtZBxQ2XbLD1oYWI72Rol6gLV4C/vPANjkzTKlCI01cN
 k+9yCqaNjrL+Rh+D+BPvgGdz6hZvedwICfu64iXluYfU3rPPCP6RqyXrsEj4LgS2MTR1Vi7WwZT
 NgtXh4pbDIph1PpetrdiGlaOHmo9WwDttSdWtpfR3rpqd9QQrep/ojpKJ2cSIKcsg5x+jM2Dy8a
 MdvtdEO6USbDFtwMR89qWCIN8azAtpCG10YfJmqzHqsPJP/jGOU+9y43l2r9IHL9BF1NbYbDNCW
 r0tWuFJutl8nOXWGQ4PNKoDkZsyT4F4+FEO+dQcAKPGY6YivN/BiWF7dB6EnxH7BBqQFPTe3kZO
 Q8pQlaJ2KLBXSpbXQ4vQ09I6Up2EbgK7hxqlgJAW9dU34FoAEZfLDJBHHf89jmYhSmV/D0fy1p6
 9mP/RQE3rvJv0cP+u3EHNoErtlTkNhbq/Y5jyRV1aBgaoAL3bT3BRE0xJ729H9ISNYSRbtO2pM2
 U/5SLWLLJjVUs/Lz0ZdQgzN/qaAjNUTZG0hP/PU5VYy0LYaVpM5jfm6+ahWB0jgJNC3RUAtVE3M
 VOODh2dzWWP2adrS3k5fuXdE00n0a8qCbnosFx6VXghuaUXyFX3hWJMinlg+nb0=
X-Received: by 2002:a05:6214:4018:b0:924:95c4:5a47 with SMTP id
 6a1803df08f44-9249fe0a373mr141661436d6.10.1798096308620; Wed, 23 Dec 2026
 23:11:48 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 02:11:47 -0500
In-Reply-To: <CAF8p9v-u6gUuFB5mY4xXWtEs_hkTvpW1O4ctV_=hq3101D0t8w@mail.gmail.com>
References: <CAF8p9v-u6gUuFB5mY4xXWtEs_hkTvpW1O4ctV_=hq3101D0t8w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?VHXhuqVuIFbDtSBMw6ogQW5o?= <anhtuanpm3939@gmail.com>
Date: Thu, 24 Dec 2026 02:11:47 -0500
X-Gm-Features: Aa3M54oa3emj3Y3wkzanJfBa7r66R3ZkmOipqY_oFMIUxjPXl753T0ZEg3GY0gs
Message-ID: <CAF8p9v9YjezLpyd8+Zdrhw_GyU3bmT2rm4qUdYEj4+=FH6hhzg@mail.gmail.com>
Subject: Re: [Security] Four additional verified bugs in EFI HTTP, JFFS2, ZFS, 
 and EFI Capsule (U-Boot 2027.01-rc5)
To: =?UTF-8?B?VHXhuqVuIFbDtSBMw6ogQW5o?= <anhtuanpm3939@gmail.com>, 
 u-boot@lists.denx.de, trini@konsulko.com
Content-Type: text/plain; charset="UTF-8"
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Thu, 24 Dec 2026 15:02:11 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello U-Boot Maintainers and Tom,

Adding one companion finding in `lib/efi_loader/efi_capsule.c` (same
parser as #4 `efi_remove_auth_hdr` above), now reproduced on U-Boot
Sandbox `904d52b8` / `2027.01-rc5` with `CONFIG_ASAN=y`:

========================================================================
5. [High] EFI FMP capsule unbounded `update_image_size` -> OOB read / SEGV
   File: lib/efi_loader/efi_capsule.c:604, 641-654
========================================================================

Root Cause:
In `efi_capsule_update_firmware()` (`lib/efi_loader/efi_capsule.c:604`),
the per-item bounds check:
    if (capsule->item_offset_list[item] + sizeof(*image) >= capsule_size)
validates only that the 48-byte `efi_firmware_management_capsule_image_header`
fits inside `capsule_size`. It never validates that
`image->update_image_size` (u32, attacker-controlled, line 641) fits
within the remaining capsule buffer before passing `image_binary` and
`image_binary_size` to `fmp->set_image()` at line 654 (nor that
`vendor_code = image_binary + image_binary_size` at line 642 remains in
bounds).

Local Sandbox Verification (904d52b8, CONFIG_ASAN=y, CONFIG_DFU_RAM=y,
CONFIG_EFI_CAPSULE_AUTHENTICATE=n, CONFIG_EFI_IGNORE_OSINDICATIONS=y):
An in-memory capsule harness (`efi_capsule_update_size_poc`) constructs:
- 28-byte outer capsule header
- 16-byte FMP capsule header (`payload_item_count = 1`,
`item_offset_list[0] = 16`)
- 48-byte FMP image header (`version = 3`, `update_image_index = 1`,
  `update_image_size = 0x10000000` = 256 MiB) + 1 trailing byte
- `update_info.dfu_string = "ram 0=uboot-poc ram 0 10000000"`

Result:
    ERROR: AddressSanitizer: SEGV ... READ memory access
    #0 memcpy                               lib/string.c:565
    #1 dfu_write                            drivers/dfu/dfu.c:410
    #2 dfu_write_from_mem_addr              drivers/dfu/dfu.c:771
    #3 dfu_write_by_alt                     drivers/dfu/dfu_alt.c:118
    #4 efi_firmware_raw_set_image           lib/efi_loader/efi_firmware.c:810
    #5 efi_capsule_update_firmware          lib/efi_loader/efi_capsule.c:654
    SUMMARY: AddressSanitizer: SEGV ... in memcpy

Caveat: In-memory sandbox harness with `EFI_CAPSULE_AUTHENTICATE=n`,
`DFU_RAM=y`, and harness-configured `dfu_string` rather than an
end-to-end ESP FAT `efidebug capsule disk-update`.

Suggested Fix:
Verify (with overflow-safe arithmetic) that
`item_offset + sizeof(*image) + image->update_image_size <= capsule_size`
(and that `vendor_code` / `update_vendor_code_size` remain within
`capsule_size`) before invoking `fmp->set_image()`.

Best regards,
Vo Le Anh Tuan
Cybersecurity Student, Swinburne University of Technology
anhtuanpm3939@gmail.com
