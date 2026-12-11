Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF5A606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ovyYK1xe;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=g1LeAzkY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8593C40BCE;
	Fri, 11 Dec 2026 13:38:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1bbtgdYFLS3n; Fri, 11 Dec 2026 13:38:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 910FD40BD2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996285;
	b=rjfTmgdQJdruCF1lnoZ+7pYQrMFOGSZQBUfsxbWUHqS2qV6lQuKP0E1Ej7XiefkoHLIX
	 ZztWIH1B61u4AUFNdvZWcrkn5brZwMsOYvk7htbi8EGzfuDwdUUxmwQLdoOR6QJUDwEN4
	 WijEh11DyvObAQTtmbzb9zZdHC1vpUvWZnGJM98JxWty5+Pa17s3OOcwsCZWA1zOBMxjU
	 pAHc+VCxo2TsB6PkuiN9bISoW2PZyeTSjDqlyQkIgRwaZNe0j/Mm58nMO41UipkQ3NAAP
	 6vXxzgu6+h7HAOThHf0J2lFWcH8V0jdNkufzA+dxqeLhORStAihE7vk9vVGOSWtweQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996285;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bHc55casU6NaJ/zK417z9s16soCHg8mieTV9uxFzXD0=;
	b=o+eItWTZBQAFGpb9lM8G2MJolHlOveelR6TXK6SuydWVcllRnh6BHdl+3I03WlFRUcDy
	 CZtiEoWwoe+prOxNqB9n8AEqNxDOFQ08TifaP5Szgxa9cLMNOjSPpEnXzFbTzr0PUq3mo
	 bFihmj9NcMWG8l5HqwtpaXtZTAGChmXHV43jfo0RfPKNcbkJWo1FM+7z197sD2MiD2Pv2
	 IGgqlemFYKXnBJfwlIo+cy+AcM1FZis6nG9qb5ZdiF9V7Uncp68imIoBJ6eSndgjFrYzo
	 9REeMGG8CJ86cc26oLWF7duyjtYz/CBsohZu9m/fWOc4aN5FwBKNFm834TKKhtY2yzA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996285;
	bh=bHc55casU6NaJ/zK417z9s16soCHg8mieTV9uxFzXD0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ovyYK1xeH6dvdD9V8UT6WS8u88gmyenuos6qpvrv5fWGUcyybRzURXejNnn/8P5qC
	 3Uaie1fXivmc0W5Ys9rTEZMpSr973zWadA8+qTAZrZLegNTCliMpilc9eCwCydPrBj
	 4buK9xPhHlsDEdrlf2R7Civ26eS2HVnYhtYna5o1v3BdTphwquS0YhDbXpKIA43ujJ
	 9QAH/AannX2njyf/cXEd2C/si+HdbbMV9cljMMYjMmZ6vfr4h8R1JtxZl94G31ZlPH
	 ct03jSfCWiR3i7BFlZf8y6vkyFYXE785CoJslctmHC25yte90ZbI1xxdWzFskwGF0i
	 6erJSXI2aQk7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 910FD40BD2;
	Fri, 11 Dec 2026 13:38:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CDC8636A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AFDD380E51
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0jIyB6jPkCY0 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C048080AC6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=g1LeAzkY
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C048080AC6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:53 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so5226145e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996272; x=1797601072;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bHc55casU6NaJ/zK417z9s16soCHg8mieTV9uxFzXD0=;
 b=g1LeAzkY/JyT918DzJvdnJQAvjp16rFDryaEykyb4t25w8tE2frxnqa9ZVv8k0psgc
 1lM5EgJRrXRYRowsfLbK913OZymPyRjuiwDnh3UTkKIKZWpYRw2NXjcRFgzl5Yt18aCa
 4H3BiGI60cEpvNv/Hr9hR81BMKXh77smb4NIsKnMqaQelBGfSL+mpL73EEab+072OaJt
 X0VgGJUoMiu8qEcQegHLIVvX0pNA1bJd3qLc7y2igA9Ul0iuw1jw7tlcS6fzty4ma3a0
 KtUuLJ6aXS+UiWlD6iNhkQ3vZsx1OyYwDtHxOtBwJjdG02tioeczFlDAs6ElWG1+BuK9
 QHcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996272; x=1797601072;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bHc55casU6NaJ/zK417z9s16soCHg8mieTV9uxFzXD0=;
 b=xuvJJTOsH5teuR2IXghYCE1K+FWFSmEsXajIQpziXC0CbES2ux52L23QzxOMSs1ciS
 oP+Xkz2DX/i3TMWI61uCFZfg6ajTEuegQkaD+qBJvFvGTs+WjA2SbhIa1zBtUH3BSK6G
 7pXIxl7/C9UqO9vUsgNcUEBziMgMpXRSHxnYnxq2IysbsYCL1hvyrb3whCPV1KpR+0FY
 WZWXErVuPEEvo4ouV+3BJ2+6rRLj46wIHjGZffjoD4FGNhlPuVDlKqQ6LW69iP+LG+KU
 Ki0FPtfEUe0UthCl1uT0HR8jphHcWSh8+7UgBoX9iZsX+LqNR1+GrFyRU0otGkEV2chd
 JNRg==
X-Forwarded-Encrypted: i=1;
 AL+hErHY1CSGEXRp5n/3gS3K+//C6xDelm5juX0ZRIMbDc/odW+R6OW32tTXueXAa9b75ZXCbHJZZFs=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9oWRssRiC8XxrGgb0nkP2UnHOpHzqlCsOWcT+MV6bJQdVMBgBS
 hYLFaG+VASBgOJDzT9vGG2lwAjnr+AGNTs3TTX/KDCW6rPWsWRJN/nhnhSvT89uL0S4=
X-Gm-Gg: AZFdTZdIOuFmqHARarSvyTuZei73jbjUSYw5dwYxOwFfXtQ8HPTWI5860rzvW5bmsdp
 tuqJyesXkmVJEiIQKygAZ7F/Mm26SaGEqqzr6opZgwMOwyjRu01iM624oiE7OGdwxLyWqusYOu9
 5dcruC429VMPOP6gD5/0B56Sm4hJf57Sws8RSLoydIiCAUXinYPJXFR0pHV4bY/ID+FjNqq+Awb
 XcPG5DHhANVew30Qt7rZUIvkiCkNIGZgmHfA8c/WdTYUaUJZgHrip9axNWra2ZTKN1FubfhGpy6
 bcKX6G2G8viXQdWNsX2k+3oRjOQ/4EaYV1q7AoHkeHQZ4M7XE9OXN6x6zynCWzf4Rs+EF0b/2eA
 f5Y65NczOWA7HcSJfjDTZYqbvEfTFamq3JeBij7ldkSYbDmHm4BrRd4V9/agKBm5soxzQgAivrh
 8rNC0pu8alWaAahlvZGcAw63BW0Doz9MdTd3rNcs7sUFFbgyQY9DfDD9IAmr55to3d/mOT1c9Kz
 8hD1I4D2b1WmljRoSAnCt6fX0gT5WYm3JWCrxsgKckhl0dVE2eV5HgNCGDJr0dTuy/hZbEf0PIs
 NdqfXracIVcJLvS5MCtBSKISb2yj42uN1rV8zgIGdHNp1OusngQTotKJIgKhNw3EL/UrvDnzETE
 +8gESX987hX4tLLyiSa5rvhQgMRLt/rp58LL+hwUOQhQkZuMjxZG4Ve/yY7mRzOd3a8E8tBgyRq
 RmOf2I6WOrayfoalS0sm8VroQ=
X-Received: by 2002:a05:600c:1384:b0:4bb:b0d8:333c with SMTP id
 5b1f17b1804b1-4bc27a404c2mr50890635e9.31.1796996271701; 
 Fri, 11 Dec 2026 05:37:51 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:51 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 09/15] i2c: at91-i2c: include arch specific clk.h only for
 AT91
Date: Fri, 11 Dec 2026 14:36:27 +0100
Message-ID: <20261211133730.975206-10-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211133730.975206-1-robert.marko@sartura.hr>
References: <20261211133730.975206-1-robert.marko@sartura.hr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Microchip LAN969x will not include any arch specific clk.h, so in order to
support it only include <asm/arch/clk.h> when AT91 is selected.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- Patch unchanged.

 drivers/i2c/at91_i2c.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/at91_i2c.c b/drivers/i2c/at91_i2c.c
index 7a9e9c4d4e9..3ff690b810c 100644
--- a/drivers/i2c/at91_i2c.c
+++ b/drivers/i2c/at91_i2c.c
@@ -14,7 +14,9 @@
 #include <fdtdec.h>
 #include <i2c.h>
 #include <linux/bitops.h>
+#if IS_ENABLED(CONFIG_ARCH_AT91)
 #include <mach/clk.h>
+#endif
 
 #include "at91_i2c.h"
 
-- 
2.56.1

