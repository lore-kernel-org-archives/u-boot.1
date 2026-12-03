Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B86B606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m8xmnaPN;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=PyDtBQy6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CDD9B8662A;
	Thu,  3 Dec 2026 17:20:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f-821OP7gabu; Thu,  3 Dec 2026 17:20:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3964A865E7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318419;
	b=Pj0Sq73a18FlN1FzR4HXWQLpyL200NS08vYVo1NH7qVxOiqRIx3A2SgZi3StwHsuSdxX
	 KpTHGbjR6KymOk7fERqJqsNFXGqe6GsRrAFI6bjml16UzrgEnTm27pnEMkwMUnsCbcplF
	 GQumHuPgkW6qG3Wsh+zmNx7XfHuYykkXGzdjE3CuJkczc6e0E4JunQ/T94O/yZYn7Rphq
	 VIpNWe0qth4rf5UZIekV+gOucGc8A2TwxL08Eg8+SCMR8Kzg4hL4rSTJM2PsuKgSQSE4/
	 EREOjBFN7McBT8vwO08lPJl683wGUIu/cPJ0psSxkJwMmmaPszavsSxmFSp7zFxL0zg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318419;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yOepYucVK5n+KGSCGzPGNbzHGvtRseIzdoo4/StmanY=;
	b=ZCcAxjv3WoED/SgOLoERjTv/EP7d08grir4aDcvTRh7b32xSE34mfpGFgwBcqvT1X9Ux
	 YF803ZcfsTMnVF8rY/yJDCVkjpNfTWpsw+w9Yl/yElEnFx3ATwrTHWYmNk/0P4XS/KHtN
	 c1aTxS2VxY54YgwVQT/8+D88C2v4UgLIkS0GHc5a1DTxJgu59SDhjuJAbwuEUBEhAhat0
	 wFEbolKiRUARwf9j5wCv9gtm1DMdTH+mi6kKU0k0ek5VDYvksk82im1Fwt8mfotvBk+Vq
	 mFGuhVGuuccJnZEBteAgjcig4fI03wXfraUv/De9rrSYe3Vh9s+hJ2CokgnDpSyWmNQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318419;
	bh=yOepYucVK5n+KGSCGzPGNbzHGvtRseIzdoo4/StmanY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m8xmnaPNXu9B9IrTNRKTtF3C/eQOGKDaRjoFlpAollBPQWpQccxZ/PDHkUjftFN1T
	 wb2OwgPzjk2h3o1Dz76ty1TO/V7FM5hwWPQ9KaZdGxzY8Ie63Ou/U3lMidOBj7KmNm
	 F3YvrgoQm5vlrXCPjONburPk7CQKKYGme343Q6Q0amHlz6H5b5yGLSjEqxkmSd1YpP
	 iTfSdmhPZutxtbIEwdfuHx5pmsUMHsr7YWTonE/vJsTC2zzBOFGkKsN9W+wTWJPb4a
	 sbv111m6ncHSyNAT9nj2CJQwqr0v00hCAnF/Y16vmCTo8rsQFtrR1CB5B/JYzorOQp
	 5J6SSE8XDD4JA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3964A865E7;
	Thu,  3 Dec 2026 17:20:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A3DE9D9
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6CB304096B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C-YPTNZiKOdv for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 39C0140567
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=PyDtBQy6
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 39C0140567
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:48 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so49905e9.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318387; x=1796923187;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yOepYucVK5n+KGSCGzPGNbzHGvtRseIzdoo4/StmanY=;
 b=PyDtBQy698/LDJxKVBx1tOy8y/5gNAVkWb5zQkq/qR32Ey6022NWaPDXSmK2sFxTcH
 ezXhPPbbeyFW/q067XtuLfcnEwIaWE0yZL8g3p/Xe4lx0fm1a+EskprO5tUHl2eCzXQl
 lDiPP6yKEUwXCjDZRxmGnJSUbZCY+VCSPG4eY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318387; x=1796923187;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yOepYucVK5n+KGSCGzPGNbzHGvtRseIzdoo4/StmanY=;
 b=ex6vD6A/SY+fu3zY4OdGZ7dhxiGfuyfvwAbRkAxxZ/SDwsbeoU/racnlSRrtwBg7zW
 1+7zPIJeBxdJfREtuIu9HT3daeQ4JSAJf8QvFmdbVzoRsqj18d3lhxWMlvJ1qCooz+us
 DxXWtgHkw4hdXvDgA5Z+iOEb/zE77UqKw37Ny1LKLFpAckuAJIAY+psby4c74t/SEeFU
 rzjb5x3mUZN8rV4iN+5cUtpf8nRmVh4PNoJv4voMDUkBYbq745rSogQF5k9g+lM8qg3y
 LvMyPSxYn2tak+GsP8gVv6C20Qc+q6vuZx/ie0s6ein6moC3zZgIntYYwsrSXjPv7pfa
 sp5g==
X-Forwarded-Encrypted: i=1;
 AL+hErE1GvvsoLdneEZeg6dHlpvJeomt8vncQeTK4PByn1ROXdK97E4md2jxYn6FSDdiSvk5VdkJmK4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9HGJXXHEKHKlaaABXhWGrmrLi0pWz560Xm013Ps2ynQlI1q7sE
 phy8WQe74IJ61N0gciVjpAJykpBVtkq+Qv2WipQDF77BrL78XQTqvyFB/IhveXX4Yxc=
X-Gm-Gg: AZFdTZdiBpuhruCFiwoe5LF26MawXISJ5vhN9qrwmL5h2VFo26DKb9EOTu0x+vODVjw
 xBdOatVKnQi+x44YSzBqpmmtSo1RMncYWMZyzBXtGXBobb+tOFN9lqRIULI1DMf10FWLlbhrsMF
 LQA5N/F0sRa4a+KAHG1oX4blMFBoyshaOn954TJWLZ3o3fFNZL5u9vdcjovr7cuRbaWo+9TJ6ZS
 +KDYWl4px7s6lPcwkC/PJVNaPtKJ9aqQEI2I2j8AxjUJDpNPLelqUCKwup51f4FyzNMg2S9zVUC
 qbOxYyOppH8A+AbPpINEem3z2I3DngVE0Hyom0q806PxiSlikINa2PI6wr5XzEYiYZBEqXwc2+1
 gKqvdSGtI059uOXkoFskOu993tSmaM7hbkxuw36rAciEJ0YXNY+HJ1QE6m8IKMvb+QsSwiwxo7j
 UbjCXkA0tXh1BPJvMNhevhnVYLqhOy/lLH2t2R6jKLwW0vDmmfHwCXOSJ3sHSpBh6FjdESqng3N
 CW6z1ZCM/Q1LOae0qGtCYJP/B2fkuoPrHsF4tJp/8LUeHw2G3JnMa3nAJsQUZ1TCjafTGzMIKmx
 eY3Pt/cGbejYFjrqllYgE3ny+qrMAgUc32AyXcDygimJYECJHSC5cC2migiKhn63cE2cnZU+XAc
 c1FioWX/C9z7C4+cIAZfi2VGnt8yDuQjYQerv5ORiZl124qTQtV/sYTQh1wxTF21oXsxdYLU/Dd
 fiQsll1fmMAmUlEA/MgdB8T4I0XMbP7iY0y31NcBcZ3ycH5ZA=
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id
 5b1f17b1804b1-4bb888106damr901804835e9.20.1796318387160; 
 Thu, 03 Dec 2026 09:19:47 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:46 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 29/29] board: engicam: stm32mp2: enable simple framebuffer
 for the splash screen
Date: Thu,  3 Dec 2026 18:18:14 +0100
Message-ID: <20261203171852.62649-30-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the simple-framebuffer node of the Linux devicetree to preserve
the splash screen until the Linux display driver takes over.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

---

(no changes since v3)

Changes in v3:
- Add Reviewed-by tag

Changes in v2:
- Drop a redundant comment

 board/engicam/stm32mp2/stm32mp2.c        | 17 +++++++++++++++++
 configs/stm32mp25-microgea-rmm_defconfig |  2 ++
 2 files changed, 19 insertions(+)

diff --git a/board/engicam/stm32mp2/stm32mp2.c b/board/engicam/stm32mp2/stm32mp2.c
index e15141677775..64fb44fd7f02 100644
--- a/board/engicam/stm32mp2/stm32mp2.c
+++ b/board/engicam/stm32mp2/stm32mp2.c
@@ -12,6 +12,7 @@
 #include <env.h>
 #include <event.h>
 #include <extension_board.h>
+#include <fdt_simplefb.h>
 #include <fdt_support.h>
 #include <log.h>
 #include <splash.h>
@@ -218,6 +219,22 @@ int splash_screen_prepare(void)
 }
 #endif
 
+#if CONFIG_IS_ENABLED(OF_BOARD_SETUP)
+int ft_board_setup(void *blob, struct bd_info *bd)
+{
+	int ret;
+
+	if (IS_ENABLED(CONFIG_FDT_SIMPLEFB)) {
+		ret = fdt_simplefb_enable_and_mem_rsv(blob);
+		if (ret)
+			log_warning("cannot hand over the framebuffer (%d)\n",
+				    ret);
+	}
+
+	return 0;
+}
+#endif
+
 #if CONFIG_IS_ENABLED(OF_BOARD_FIXUP)
 /*
  * The FWU metadata are stored in the boot device, the SD card or the
diff --git a/configs/stm32mp25-microgea-rmm_defconfig b/configs/stm32mp25-microgea-rmm_defconfig
index 73f8f7cf96b6..d5ae71354736 100644
--- a/configs/stm32mp25-microgea-rmm_defconfig
+++ b/configs/stm32mp25-microgea-rmm_defconfig
@@ -24,6 +24,8 @@ CONFIG_EFI_CAPSULE_ON_DISK=y
 CONFIG_FIT=y
 CONFIG_DISTRO_DEFAULTS=y
 CONFIG_BOOTDELAY=1
+CONFIG_OF_BOARD_SETUP=y
+CONFIG_FDT_SIMPLEFB=y
 CONFIG_BOOTCOMMAND="run bootcmd_stm32mp"
 # CONFIG_BOARD_INIT is not set
 CONFIG_SYS_PROMPT="STM32MP> "
-- 
2.43.0

