Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6A7606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XppZvcT/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=a+5HiHF8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D3D640564;
	Tue, 29 Dec 2026 21:26:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 969gUznEy4-y; Tue, 29 Dec 2026 21:26:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6A17F4054D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579596;
	b=bjA29C3I2B+M+9MdTky+wU782K7+arj7nI2FklDweKKiEJyu+UQ2CcoUnqnX+ACL3Cf/
	 uDsY4Wfbi3YFNAQT8aF752sijWypxn9XrfASLJrLDtqWBYGOU5FvsD7dVXwKleYSdNhDC
	 6LU6c/qkLg6CoUviN0v/wokFwCtJmC/aEBmx52oLuRlRp5R5qY5+p/TwhJOdVp7rOTH1M
	 lUgKB2F94AMQ2Y6CkY+L3QCz0BAjTOE0DkVYcfodRCs7O01GsRIeJ3gHD5XelCHPWL4rb
	 /lBV11IfbBTD0QMdLyhh2MUpeb1tXCUoGy8qJ4eVyrbnePqmNAzEP1oiwpz9dn5NvpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579596;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rii53hYwQ8azrb4JrGxDNocjZ6dXhEULm2jJee5N2x4=;
	b=bnnQEMLFag6ZWwWKisrXoWj5kHThi+tXmUCWVV5iiWZRqfzktCfzOR6hEU5lWGVN8PMn
	 1uBqkvZJCT1vHfhEybBHY2HKx0BYpRwKG/+NZjzMg6bpEyiubW+FGxwxCn0b/jP8q8zI7
	 DybLgzC+gjJLJnw9zuFBdNmy7dM92kKo/5R73Mv4YPoSHdRfuZdzKlhKNkSnNmkzmbl7p
	 p6pucm8syOboDmDvMlniOJJ8qRgYMozRTw5Oi7EGPIpkuuyaGF47/9xs2VSoxlqkc1p4o
	 BThEgq2biWmT2ugEDap9Ha65z87R1AKZZWW8T+o6fZQGW/i7+0VrqySo7SrTNTqI+Ew==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579596;
	bh=rii53hYwQ8azrb4JrGxDNocjZ6dXhEULm2jJee5N2x4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XppZvcT/vAEv/mSQd91e/AI26p+vp8MSfCs9Ypi1jA2eAOkiNDJf3u8AsZpb0CfOk
	 ERIGsqLY9zMyDd9guNGpwXycXAm+dw9HtOYqOpvKX6b+JfDI10ZlV0oC7buyab56Rb
	 WaZoPdJWaMWpxSTnHkiXzlLE1+PoUwK/EzdYHwNxAusLu7fvy54AHUocE9K+hQK4BY
	 QWd4WK68ymG3aSBlR3oUpaLqpHII3SokRlcXBXrQ496eUmkMvbcwdjNCv7d4LcPAqm
	 1TT/nRnEvUXL6TD4G++CQt6tQaDW53lXEMabgY7dsDsqcZbfbuh3BFOzvWz0ePxrkI
	 JJ8+qw1x0VLrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A17F4054D;
	Tue, 29 Dec 2026 21:26:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 366E043
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1C8EF808D3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 745O3QoIh7Yo for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 31906808C6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=a+5HiHF8
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 31906808C6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:30 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso47291625e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579589; x=1799184389;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rii53hYwQ8azrb4JrGxDNocjZ6dXhEULm2jJee5N2x4=;
 b=a+5HiHF8L8qzMbL0hI6lu4W18DwO7QPC38/EWvwVT1DeZ+gNNPKu/52XwSdWwOG79z
 cic4rfFMQKwOW59xupxMS+lWhXvHlIhokux/hmSVCd+tIilObMvNL5cwohP98K0WWN37
 43vtCj79pCIswj2Zc+AUkgIVfZSiPJYkv12NMt45cfY/xZTHEqogi1CAYqRPz+SHYWWn
 hxLSsgrQ1nmylyWrJHSp+ZJz7LrhAtH8VfaFxFP9OJtgk3TRCdnlQvotncrSgYwNX9/O
 tJGXCdpok2ml/JLPK/Iuv8rfLh5kk5LnmgVIFz5UyiZ21/lmJjuwffzyoABCAyHrC/eM
 rYuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579589; x=1799184389;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rii53hYwQ8azrb4JrGxDNocjZ6dXhEULm2jJee5N2x4=;
 b=rdynxvqLWAacmZNiL20uPlDLDQsBnzDRqFw+mUOiZ+/WZWIyiW7pczuHrcXk6JSJW9
 ckRCzk4pUpgcR3W/UyfqSsfgGzLnZGiRJtTN8ZbD3YtnHUiA0DP+2YrawpqBbVC+G6VK
 Y98DTvp693PdPTit2gsI51g78nxmZSM2V04QGzihA7ck0rhqYjm0IMQ2O/5TFHHvR4bM
 rGtteFcd/j9U90iHNccKynYf16sWfd+twLcJkcM9z+NAns2Jae854ApN5Na8sChE70kF
 AIZM0jILikIZGhLOKDdV8Pg3fLuXdMNa4RTpgXHH+yocPTL2vbmfX10KhKqcB+c5kwpJ
 0A+w==
X-Gm-Message-State: AB4q+uG1rqM2owTP/jZNZLpTzMaqS8MmYIVlaGPRTO+Uie3HaaXaOB7+
 a5wM2u5JG6jmrJQc0lJX7i1OUMgQUQ+g93i9ijeGM0yXsVHHmByRxp4Iky20dDPGWzM=
X-Gm-Gg: AZFdTZf8FcA9fS3GRi0h93Xs3rmZktbK9IU8peEoD1ANDpPzzBhJOeY6W28+0HH0Z+2
 k/fHC2p2pi+/CcRhG8xGDukPIF7zddV7o4GDJhL2vq9oJ/QWx4kbDWNwYiy29a70GDKwbpECC5T
 3nkIjydyddtRQbaylOTitmw3rlmIgBIJDr5G6m1+klNOk/dqQiTUn9r5UD7Kzbv0C45SJbj11wl
 PQl8Qly/Oaj/2GBo96ix+/j6rseT1/qrxbEz8qzjkVZagtOmxAIxfUHY492BAkfEZ5ajegCtlI7
 GapLn/oEX69/9C0Vmko/xdAeacoW8h2XeUpOoDqfM9i2jsSdXeMoa+YrGoKvwJP7f8m4F/4vDYv
 bcjU0a07XUNZz+bOWlKdWRYVcFlc2u9ZlnZ4tJXbP58Kjkyd4oWIm2mwWR5C4wPjaHrDEMhJzw0
 WsxC+sC4pxGyeSZeMPJDeqQKIUDQ+ItVVh/DQOpcHn79AEzgc1dxjZHE7Q7v/fMyNYwEFqYq6jQ
 3YZUxC1xM2JBW2BwtPXCo0u+kr5AbGagLuV5zKnX6YeLExye0c1eLCf5XqZXT2kwL+yBbX1eMZN
 piKc/7gjYYNkkQUn/bUM3AtRyifeNyYexJe24kKLkXD9jelr9Z+KhqoQPeWDoWsRb2vP41nh6Tu
 wFPSCBfMTRb+dt/rVQn51+nOZIB9FVbcRVTgClbI=
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id
 5b1f17b1804b1-4bdd54b9cb2mr383978125e9.11.1798579589215; 
 Tue, 29 Dec 2026 13:26:29 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3635415sm406633155e9.0.2026.12.29.13.26.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:28 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:24 +0100
Subject: [PATCH v5 02/14] env: flash: Merge CONFIG_ENV_ADDR_REDUND parts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-2-e055d9382a80@baylibre.com>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Bradley Morgan <bradley.morgan@linux.dev>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
X-Mailer: b4 0.17-dev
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

From: Marek Vasut <marek.vasut+renesas@mailbox.org>

Merge consecutive CONFIG_ENV_ADDR_REDUND parts, no functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/env/flash.c b/env/flash.c
index 862aef368c4d..1776211cc6f7 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -65,9 +65,7 @@ static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
 /* CONFIG_ENV_ADDR_REDUND is supposed to be on sector boundary */
 static ulong __maybe_unused end_addr_new =
 		CONFIG_ENV_ADDR_REDUND + CONFIG_ENV_SECT_SIZE - 1;
-#endif /* CONFIG_ENV_ADDR_REDUND */
 
-#ifdef CONFIG_ENV_ADDR_REDUND
 #ifdef INITENV
 static int env_flash_init(void)
 {

-- 
2.56.1

