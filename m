Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA460606A31F
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=k5fn0QTV;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=O/ALJ5YE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8EF5A40557;
	Wed, 23 Dec 2026 17:03:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id egQyo9ys99gF; Wed, 23 Dec 2026 17:03:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7CD1040AC9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798045404;
	b=qITSaytCRcpuilA50RgIE82Vsn3ZrUBrtWrTq5dXWQoyX5S20ylGbBbKS/JF6I5I7EhK
	 P/XSncKDmUyngb8b8fJ8ARbz4uZE9FLNyRnVkO7sXPNYIxkpRBVVDQgNOsi+1QxKcuZ06
	 MDlcSgLZDg5w8sDHLQdJQwNcUPqa+HBvvGI1J9wP7TeD0yF4asCneAAkwXdmP2kPxnRN8
	 whx/BDN1YD/aLjPN+0adwvBpuk52qBBnqJU42ulL4yWGEUpuFotxrg1Zdfp5TZatsAx6c
	 ZqHaQsBfdqbB4N0qbC8/x2ppWAfWtMGQoFaF7Y0JYYaEs209gcushVhGYL8iadu15JA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798045404;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Q1FAGLz6K5SEFPDjXwOcD0pcsWCcJuZPVANXtGLKH68=;
	b=UKI7EMHyIr1auuQCqc4YJ5dA4DIIx8IVeZWsrgwYELBXw1JUgmLzgQ8KHT9RwqJTcAfs
	 wd2QGXIrd6Xp+j4FV/hkz2dDPAGsEzE3vWQiv9xA2jpYvCzkFcvEYdPpZytN/5HlalwYQ
	 oN3ZdkzI7tSVZnhFLLKQ74dnIknI0AT/nnXksELKNJVUhXDG1pxToIQRBH1TOV827Mi++
	 4f/uB/HJwC5RxH0dq7+JJVA04sx7bmVXDvpTAUMof5yZ3oGkU7Aii4zkrinGCu7Ob0LYJ
	 Arp5WhtQTRLGCdqdvXtM+9MrYOctjDnwIJpOhTR8oZCU/K7GnKhonc5jxrmTNSVOY0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798045404;
	bh=Q1FAGLz6K5SEFPDjXwOcD0pcsWCcJuZPVANXtGLKH68=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k5fn0QTVjsP9nxGY3pczlIwzvhcCSoUKEXGWojXEdNRqPro0LT1d+fWXkt70xCz+E
	 RgB87IpWuM7uVurZwjZ+pWruQ7BGO36fhP+7AIN7gwvhS3Dd5HPoseHvYIm2KBIWsz
	 S2AdPTZUgq9zcOu4FJuPtawWyxYuM/RjxPja1ZAqhzCUc8Yw8fR8voYO2wccJCksFG
	 ocfcXHweNbSsYBOb8Ux3v8R24sByE10L3zxqSxaN0IdvlF/rO+cIH+oiOLYdIyCrx6
	 Mt7vPkC4umPnXFTqBidOsJ3OhgM2XapP7vmR9a36y1IhyJQp+Gq/+6tMA7YJmrl00y
	 5VtKZ6vhT8PCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7CD1040AC9;
	Wed, 23 Dec 2026 17:03:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 72B441A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 16:56:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 63BE960AB9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 16:56:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RdDbwCKgFBlP for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 16:56:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2302260A9B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=O/ALJ5YE
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2302260A9B
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 16:56:16 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4efa6ffc0efso1498238f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798044975; x=1798649775;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q1FAGLz6K5SEFPDjXwOcD0pcsWCcJuZPVANXtGLKH68=;
 b=O/ALJ5YEKSU6rS3s3FEitwrRy0DyOxvpCO60Qsxi/ocebQaZaJZhgd1L7JK991TzqL
 aX6lEnyxKqV5H3FC4ZqnR7jp0dxk5sDbR0Exicl9EWnX/UBuFGgwLNMIRU9iyfr9Nq1b
 LQRr22/tokpOXMZnItKYvOOpMuYY0D4b1fL88CpS2Uvd4sb18FKbI3zf7OV8dPIocuG3
 OsZLrV20tEBNrv8bEvdYZZ4tzXFKBK14P2I50mKsSiQ3rgPZwmfbeDdt2itJNmxcA1sE
 cq2EHU1tmIVOATZYLitisKgEpmlE//1FzeZKucQLuB2UWtA10Z3gq/8cbwz01MCqx1R/
 f5cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798044975; x=1798649775;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q1FAGLz6K5SEFPDjXwOcD0pcsWCcJuZPVANXtGLKH68=;
 b=nFYzq8YzrFuW5ehOvIvEgHLQtOlO9wVRXopy+JbIl46wj/F0FBWZmLQi9li9nxtYHt
 kPat6pBO3qNQgPUmNwzq1Fo9A865m8aVi6TWQzhmg9qn2Dd5h7Dr5wqNgY30np7pdjSw
 umPPu42L1hyT7b9FYdVsSJD5KP23505nA1slWZAEmVnXsI+2HysFHeC9v25BCSCLCMI6
 tWl9GQMbD2sMDfP2smt77a8dfvLZLK1gpRd9kl3W1UrsYEJbskilCwPdJSe7bSD9CfAw
 q402qZLgoUW9Lk4YASextBAooV9/LhjxV4Fl0Qq9Uw8UrDkRrHojvT/r93g5IW3Cg1ZN
 bWKw==
X-Gm-Message-State: AB4q+uFLb4c3IfBU7i+cXKSvf1ICahfT9xDhH/3+Vgt3CrSA3ww3T1GV
 5/RFG/eyK75UPMJXH6k9vgsz/RUzLWZRJrgavuMcS3Ue0F0PlqFt2tx1XGfLImiw8uw=
X-Gm-Gg: AZFdTZdmb0gjBJhfA76jDt9bj817zc576tS53Y2QWwbX1Dy62hNfFHSQf4dxZOVfd9r
 f/GeCMBFaeejMFUk0QNP73W4F9+lf76PcRA8+9SCXbv0HjYrNUN7SKdtfTyWj8+6FT3+cJQJdt+
 dsk6qNjN7UJpD/GycvRX6/oAh/ydw2FZE/QzIi+ubDodZKS5xhVjJX37yDxr6rH/dG/k4PJB0Sa
 KQ2N6wlbS004nVwzcoAFM313jEiVFg3LkhtqQ+zu+lDRfravTXNSbONDX0m0Hui1eY9G5matMAi
 pBljZdzKyRAPGgl4ZfkDskr9MQ6xgThXJIuKilVVD6lVm0WhGlPhl4/dWEO/OfPYaj4nKmPWPKu
 Ks92pReYgc+TQGjp1V4mbwr5aqYVQgpsXaAQwKRWVSNSsceTlI+HFA4GjjYvFC29XxUODBzYBon
 c8w5Zs8JgOvVoWb1SBqhguZRbLWjGfbty87qzSwMPKLRScls73EOQl/U1t/pH4XYkhtZp1iM3H9
 jv06YQ8tHFyqFOIG/209dKpPTi9JoDKcs2kJtEgsihqvyTLEsXneXIl4fOpAJNQdfgW+WoMCD7p
 1lmDjzeoH5M+8jcn/wCI5gkCmkyL0uazDcsPkheVsYWWC/nKPY5htOsvlri85EuXf3q2vZvdolR
 XJ71uOrnazXK10Gx0o4/9N2Ew0qailHo48syiV3gTogHLS+Gz
X-Received: by 2002:a05:6000:471b:b0:48c:585b:8825 with SMTP id
 ffacd0b85a97d-4f00dc0af06mr12640889f8f.18.1798044974857; 
 Wed, 23 Dec 2026 08:56:14 -0800 (PST)
Received: from alchark-surface.localdomain (bba-83-110-133-2.alshamil.net.ae.
 [83.110.133.2]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1420635cfsm5372315f8f.29.2026.12.23.08.56.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:56:14 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 23 Dec 2026 20:55:51 +0400
Subject: [PATCH v3 1/2] rockchip: Define the env memory layout before
 rockchip-common.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-rk3576-load-addr-v3-1-7060581565ad@flipper.net>
References: <20261223-rk3576-load-addr-v3-0-7060581565ad@flipper.net>
In-Reply-To: <20261223-rk3576-load-addr-v3-0-7060581565ad@flipper.net>
To: u-boot@lists.u-boot-project.org, Jonas Karlman <jonas@kwiboo.se>, 
 Kever Yang <kever.yang@rock-chips.com>, Quentin Schulz <u-boot@0leil.net>, 
 Quentin Schulz <quentin.schulz@cherry.de>
Cc: Tom Rini <trini@konsulko.com>, Alexey Charkov <alchark@flipper.net>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Coia Prant <coiaprant@gmail.com>, Chris Morgan <macromorgan@hotmail.com>, 
 Frank Wunderlich <frank-w@public-files.de>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Andy Yan <andyshrk@163.com>, 
 Liangbin Lian <jjm2473@gmail.com>, Joseph Chen <chenjh@rock-chips.com>, 
 Tianling Shen <cnsztl@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>, 
 Chukun Pan <amadeus@jmu.edu.cn>, Klaus Goger <klaus.goger@cherry.de>, 
 Heiko Stuebner <heiko.stuebner@cherry.de>, Nick Xie <nick@khadas.com>, 
 Jacobe Zang <jacobe.zang@wesion.com>, Jiehui He <jiehui.he@foxmail.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Peter Robinson <pbrobinson@gmail.com>, 
 Jagan Teki <jagan@amarulasolutions.com>, John Clark <inindev@gmail.com>, 
 Deepak Das <deepakdas.linux@gmail.com>, Alexandre Vicenzi <linux@alxd.me>, 
 David Bauer <mail@david-bauer.net>, Xiaobo Tian <peterwillcn@gmail.com>, 
 Sebastian Kropatsch <seb-dev@mail.de>, Ilya Katsnelson <me@0upti.me>, 
 Dennis Gilmore <dennis@ausil.us>, Niu Zhihong <zhihong@nzhnb.com>, 
 Suniel Mahesh <sunil@amarulasolutions.com>, 
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Tom Fitzhenry <tom@tom-fitzhenry.me.uk>, Loic Devulder <ldevulder@suse.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Levin Du <djw@t-chip.com.cn>, 
 Fabio Estevam <festevam@nabladev.com>, 
 Akash Gajjar <gajjar04akash@gmail.com>, 
 Maxim Moskalets <maximmosk4@gmail.com>, FUKAUMI Naoki <naoki@radxa.com>, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>, 
 Banglang Huang <banglang.huang@foxmail.com>, 
 Eugen Hristev <ehristev@kernel.org>, 
 "Matwey V. Kornilov" <matwey.kornilov@gmail.com>, 
 Jianfeng Liu <liujianfeng1994@gmail.com>, Lin Huang <hl@rock-chips.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Elon Zhang <zhangzj@rock-chips.com>, Joshua Riek <jjriek@verizon.net>, 
 Johan Jonker <jbx6244@gmail.com>, Martin Herren <sputnik@on-the-web.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9887; i=alchark@flipper.net;
 h=from:subject:message-id; bh=xztK3JnxF8Z0sS6hhoPzExz+5G7RlcGQB8PSxAiGmtE=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRr/5Xt/TEts/Cx2kbjo8vOmAVJzn+lZlZ7r/BQUr3jM
 r/nySkyHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEz1uzUMf/j8e57abzxeesw+PeT4MY60iwf321woyXo/3Xu+ZeLX+asYGeZeDuD
 L2SvI2dXD/KtmruDO3zFl2w/UPTl/5uCdBr+XNRwA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-Mailman-Approved-At: Wed, 23 Dec 2026 17:03:21 +0000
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

Move each SoC's ENV_MEM_LAYOUT_SETTINGS above its inclusion of
rockchip-common.h, so that the common header can see whether a SoC
header provides its own layout, and supply or demand one otherwise.

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 include/configs/rk3036_common.h | 14 +++++++-------
 include/configs/rk3066_common.h | 14 +++++++-------
 include/configs/rk3128_common.h | 14 +++++++-------
 include/configs/rk3188_common.h | 14 +++++++-------
 include/configs/rk322x_common.h | 14 +++++++-------
 include/configs/rk3288_common.h | 16 ++++++++--------
 include/configs/rk3368_common.h | 14 +++++++-------
 include/configs/rv1108_common.h | 12 ++++++------
 include/configs/rv1126_common.h | 18 +++++++++---------
 9 files changed, 65 insertions(+), 65 deletions(-)

diff --git a/include/configs/rk3036_common.h b/include/configs/rk3036_common.h
index 0bf9e8b9a2e6..e3016f430f2b 100644
--- a/include/configs/rk3036_common.h
+++ b/include/configs/rk3036_common.h
@@ -5,6 +5,13 @@
 #ifndef __CONFIG_RK3036_COMMON_H
 #define __CONFIG_RK3036_COMMON_H
 
+#define ENV_MEM_LAYOUT_SETTINGS \
+	"scriptaddr=0x60000000\0" \
+	"pxefile_addr_r=0x60100000\0" \
+	"fdt_addr_r=0x61f00000\0" \
+	"kernel_addr_r=0x62000000\0" \
+	"ramdisk_addr_r=0x64000000\0"
+
 #include "rockchip-common.h"
 
 #define CFG_SYS_HZ_CLOCK		24000000
@@ -13,13 +20,6 @@
 #define SDRAM_BANK_SIZE			(512UL << 20UL)
 #define SDRAM_MAX_SIZE                  (CONFIG_NR_DRAM_BANKS * SDRAM_BANK_SIZE)
 
-#define ENV_MEM_LAYOUT_SETTINGS \
-	"scriptaddr=0x60000000\0" \
-	"pxefile_addr_r=0x60100000\0" \
-	"fdt_addr_r=0x61f00000\0" \
-	"kernel_addr_r=0x62000000\0" \
-	"ramdisk_addr_r=0x64000000\0"
-
 /* Linux fails to load the fdt if it's loaded above 512M on a evb-rk3036 board,
  * so limit the fdt reallocation to that */
 #define CFG_EXTRA_ENV_SETTINGS \
diff --git a/include/configs/rk3066_common.h b/include/configs/rk3066_common.h
index 6a3b6900463a..31258f46c42b 100644
--- a/include/configs/rk3066_common.h
+++ b/include/configs/rk3066_common.h
@@ -6,6 +6,13 @@
 #ifndef __CONFIG_RK3066_COMMON_H
 #define __CONFIG_RK3066_COMMON_H
 
+#define ENV_MEM_LAYOUT_SETTINGS \
+	"scriptaddr=0x60000000\0" \
+	"pxefile_addr_r=0x60100000\0" \
+	"fdt_addr_r=0x61f00000\0" \
+	"kernel_addr_r=0x62000000\0" \
+	"ramdisk_addr_r=0x64000000\0"
+
 #include "rockchip-common.h"
 
 #define CFG_IRAM_BASE		0x10080000
@@ -14,13 +21,6 @@
 #define SDRAM_BANK_SIZE			(1024UL << 20UL)
 #define SDRAM_MAX_SIZE			CONFIG_NR_DRAM_BANKS * SDRAM_BANK_SIZE
 
-#define ENV_MEM_LAYOUT_SETTINGS \
-	"scriptaddr=0x60000000\0" \
-	"pxefile_addr_r=0x60100000\0" \
-	"fdt_addr_r=0x61f00000\0" \
-	"kernel_addr_r=0x62000000\0" \
-	"ramdisk_addr_r=0x64000000\0"
-
 #define CFG_EXTRA_ENV_SETTINGS \
 	"fdt_high=0x6fffffff\0" \
 	"initrd_high=0x6fffffff\0" \
diff --git a/include/configs/rk3128_common.h b/include/configs/rk3128_common.h
index d8269b0ec96f..176bd52c3e84 100644
--- a/include/configs/rk3128_common.h
+++ b/include/configs/rk3128_common.h
@@ -6,6 +6,13 @@
 #ifndef __CONFIG_RK3128_COMMON_H
 #define __CONFIG_RK3128_COMMON_H
 
+#define ENV_MEM_LAYOUT_SETTINGS \
+	"scriptaddr=0x60500000\0" \
+	"pxefile_addr_r=0x60600000\0" \
+	"fdt_addr_r=0x61f00000\0" \
+	"kernel_addr_r=0x62000000\0" \
+	"ramdisk_addr_r=0x64000000\0"
+
 #include "rockchip-common.h"
 
 #define CFG_SYS_HZ_CLOCK		24000000
@@ -15,13 +22,6 @@
 #define CFG_SYS_SDRAM_BASE		0x60000000
 #define SDRAM_MAX_SIZE			0x80000000
 
-#define ENV_MEM_LAYOUT_SETTINGS \
-	"scriptaddr=0x60500000\0" \
-	"pxefile_addr_r=0x60600000\0" \
-	"fdt_addr_r=0x61f00000\0" \
-	"kernel_addr_r=0x62000000\0" \
-	"ramdisk_addr_r=0x64000000\0"
-
 #define CFG_EXTRA_ENV_SETTINGS \
 	ENV_MEM_LAYOUT_SETTINGS \
 	"fdt_file=" CONFIG_DEFAULT_FDT_FILE "\0" \
diff --git a/include/configs/rk3188_common.h b/include/configs/rk3188_common.h
index 98f2c25f3cf9..5f737f232c6b 100644
--- a/include/configs/rk3188_common.h
+++ b/include/configs/rk3188_common.h
@@ -6,13 +6,6 @@
 #ifndef __CONFIG_RK3188_COMMON_H
 #define __CONFIG_RK3188_COMMON_H
 
-#include "rockchip-common.h"
-
-#define CFG_IRAM_BASE	0x10080000
-
-#define CFG_SYS_SDRAM_BASE		0x60000000
-#define SDRAM_MAX_SIZE			0x80000000
-
 #define ENV_MEM_LAYOUT_SETTINGS \
 	"scriptaddr=0x60000000\0" \
 	"pxefile_addr_r=0x60100000\0" \
@@ -20,6 +13,13 @@
 	"kernel_addr_r=0x62000000\0" \
 	"ramdisk_addr_r=0x64000000\0"
 
+#include "rockchip-common.h"
+
+#define CFG_IRAM_BASE	0x10080000
+
+#define CFG_SYS_SDRAM_BASE		0x60000000
+#define SDRAM_MAX_SIZE			0x80000000
+
 /* Linux fails to load the fdt if it's loaded above 256M on a Rock board,
  * so limit the fdt reallocation to that */
 #define CFG_EXTRA_ENV_SETTINGS \
diff --git a/include/configs/rk322x_common.h b/include/configs/rk322x_common.h
index bab4ca015f74..dabbc5cf8abe 100644
--- a/include/configs/rk322x_common.h
+++ b/include/configs/rk322x_common.h
@@ -5,6 +5,13 @@
 #ifndef __CONFIG_RK322X_COMMON_H
 #define __CONFIG_RK322X_COMMON_H
 
+#define ENV_MEM_LAYOUT_SETTINGS \
+	"scriptaddr=0x60000000\0" \
+	"pxefile_addr_r=0x60100000\0" \
+	"fdt_addr_r=0x61f00000\0" \
+	"kernel_addr_r=0x62000000\0" \
+	"ramdisk_addr_r=0x64000000\0"
+
 #include "rockchip-common.h"
 
 #define CFG_SYS_HZ_CLOCK		24000000
@@ -14,13 +21,6 @@
 #define CFG_SYS_SDRAM_BASE		0x60000000
 #define SDRAM_MAX_SIZE			0x80000000
 
-#define ENV_MEM_LAYOUT_SETTINGS \
-	"scriptaddr=0x60000000\0" \
-	"pxefile_addr_r=0x60100000\0" \
-	"fdt_addr_r=0x61f00000\0" \
-	"kernel_addr_r=0x62000000\0" \
-	"ramdisk_addr_r=0x64000000\0"
-
 /* Linux fails to load the fdt if it's loaded above 512M on a evb-rk3036 board,
  * so limit the fdt reallocation to that */
 #define CFG_EXTRA_ENV_SETTINGS \
diff --git a/include/configs/rk3288_common.h b/include/configs/rk3288_common.h
index 52c3695ff8ed..327e32b66566 100644
--- a/include/configs/rk3288_common.h
+++ b/include/configs/rk3288_common.h
@@ -6,6 +6,14 @@
 #ifndef __CONFIG_RK3288_COMMON_H
 #define __CONFIG_RK3288_COMMON_H
 
+#define ENV_MEM_LAYOUT_SETTINGS \
+	"scriptaddr=0x00000000\0" \
+	"pxefile_addr_r=0x00100000\0" \
+	"fdt_addr_r=0x01e00000\0" \
+	"fdtoverlay_addr_r=0x01f00000\0" \
+	"kernel_addr_r=0x02000000\0" \
+	"ramdisk_addr_r=0x04000000\0"
+
 #include "rockchip-common.h"
 
 #define CFG_SYS_HZ_CLOCK		24000000
@@ -15,14 +23,6 @@
 #define CFG_SYS_SDRAM_BASE		0
 #define SDRAM_MAX_SIZE			0xfe000000
 
-#define ENV_MEM_LAYOUT_SETTINGS \
-	"scriptaddr=0x00000000\0" \
-	"pxefile_addr_r=0x00100000\0" \
-	"fdt_addr_r=0x01e00000\0" \
-	"fdtoverlay_addr_r=0x01f00000\0" \
-	"kernel_addr_r=0x02000000\0" \
-	"ramdisk_addr_r=0x04000000\0"
-
 /* Linux fails to load the fdt if it's loaded above 256M on a Rock 2 board, so
  * limit the fdt reallocation to that */
 #define CFG_EXTRA_ENV_SETTINGS \
diff --git a/include/configs/rk3368_common.h b/include/configs/rk3368_common.h
index d488f8d477a3..d5d15cb3caaa 100644
--- a/include/configs/rk3368_common.h
+++ b/include/configs/rk3368_common.h
@@ -6,6 +6,13 @@
 #ifndef __CONFIG_RK3368_COMMON_H
 #define __CONFIG_RK3368_COMMON_H
 
+#define ENV_MEM_LAYOUT_SETTINGS \
+	"scriptaddr=0x00500000\0" \
+	"pxefile_addr_r=0x00600000\0" \
+	"fdt_addr_r=0x5600000\0" \
+	"kernel_addr_r=0x280000\0" \
+	"ramdisk_addr_r=0x5bf0000\0"
+
 #include "rockchip-common.h"
 
 #include <linux/sizes.h>
@@ -15,13 +22,6 @@
 
 #define CFG_IRAM_BASE		0xff8c0000
 
-#define ENV_MEM_LAYOUT_SETTINGS \
-	"scriptaddr=0x00500000\0" \
-	"pxefile_addr_r=0x00600000\0" \
-	"fdt_addr_r=0x5600000\0" \
-	"kernel_addr_r=0x280000\0" \
-	"ramdisk_addr_r=0x5bf0000\0"
-
 #define CFG_EXTRA_ENV_SETTINGS \
 	"fdtfile=" CONFIG_DEFAULT_DEVICE_TREE ".dtb\0" \
 	ENV_MEM_LAYOUT_SETTINGS \
diff --git a/include/configs/rv1108_common.h b/include/configs/rv1108_common.h
index ff28236a21d6..aa214255721c 100644
--- a/include/configs/rv1108_common.h
+++ b/include/configs/rv1108_common.h
@@ -5,6 +5,12 @@
 #ifndef __CONFIG_RV1108_COMMON_H
 #define __CONFIG_RV1108_COMMON_H
 
+#define ENV_MEM_LAYOUT_SETTINGS \
+	"scriptaddr=0x60000000\0" \
+	"fdt_addr_r=0x61f00000\0" \
+	"kernel_addr_r=0x62000000\0" \
+	"ramdisk_addr_r=0x64000000\0"
+
 #include "rockchip-common.h"
 
 #define CFG_IRAM_BASE		0x10080000
@@ -16,12 +22,6 @@
 
 #define CFG_SYS_SDRAM_BASE		0x60000000
 
-#define ENV_MEM_LAYOUT_SETTINGS \
-	"scriptaddr=0x60000000\0" \
-	"fdt_addr_r=0x61f00000\0" \
-	"kernel_addr_r=0x62000000\0" \
-	"ramdisk_addr_r=0x64000000\0"
-
 #include <config_distro_bootcmd.h>
 #define CFG_EXTRA_ENV_SETTINGS \
 	ENV_MEM_LAYOUT_SETTINGS \
diff --git a/include/configs/rv1126_common.h b/include/configs/rv1126_common.h
index ea290f763c01..6e3fdf1cdff2 100644
--- a/include/configs/rv1126_common.h
+++ b/include/configs/rv1126_common.h
@@ -7,6 +7,15 @@
 #ifndef __CONFIG_RV1126_COMMON_H
 #define __CONFIG_RV1126_COMMON_H
 
+/* memory size > 128MB */
+#define ENV_MEM_LAYOUT_SETTINGS	 \
+	"scriptaddr=0x00000000\0" \
+	"pxefile_addr_r=0x00100000\0" \
+	"fdt_addr_r=0x08300000\0" \
+	"fdtoverlay_addr_r=0x02000000\0" \
+	"kernel_addr_r=0x02008000\0" \
+	"ramdisk_addr_r=0x0a400000\0"
+
 #include "rockchip-common.h"
 
 #define CFG_SYS_HZ_CLOCK		24000000
@@ -19,15 +28,6 @@
 #define CFG_SYS_SDRAM_BASE		0
 #define SDRAM_MAX_SIZE			0xfd000000
 
-/* memory size > 128MB */
-#define ENV_MEM_LAYOUT_SETTINGS	 \
-	"scriptaddr=0x00000000\0" \
-	"pxefile_addr_r=0x00100000\0" \
-	"fdt_addr_r=0x08300000\0" \
-	"fdtoverlay_addr_r=0x02000000\0" \
-	"kernel_addr_r=0x02008000\0" \
-	"ramdisk_addr_r=0x0a400000\0"
-
 #define CFG_EXTRA_ENV_SETTINGS \
 	"fdt_high=0x0fffffff\0" \
 	"initrd_high=0x0fffffff\0" \

-- 
2.56.1

