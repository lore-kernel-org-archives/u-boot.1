Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5D6606A329
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H4MO0IAM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUJxEfg2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8804382071;
	Thu, 10 Dec 2026 23:09:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 75xIbWFZegoA; Thu, 10 Dec 2026 23:09:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DBBC582068
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944186;
	b=FnFV5im5Ue6BABbpifzwqQYMgd770hTAhTIuqFPktBFZXktNm7I7FWxDQcx8Uc35zW5i
	 cDAglGiLQdxehrttjpHCIsjHnBVzJe3WYX42FnpyHl0dHwnQf14X5OmTIR7gjsFKaqdyu
	 E/2A0+/3npS8VgJKLKix8DCw0/wkPdXxCobeZzGVUfnN+m4KMUCTsKHGTT22vS5ynunNI
	 AIQuF63/NPE4de7kFdDlnDNkGjttfl1B0mtCc+wLGHUODMMcYTfwdSA4VaO34htZWlNAX
	 gM9Ao6ZLzttFVavltHAh7pXH4AJ00Me3aJR8xcIoj2ckELIItZI6R6VsoXW/cXMrm7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944186;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4owIMLDwrrfFYj4lAhZC2xeEo1f7IZ+ZB3OpawJf3PA=;
	b=eJCodL0YHxcm6DNmZVHIMgg2FR+77RJTxQFfuUeyhoSQ21qx0gt76LH8hZVtGGlrf/PK
	 RGLEB3BSNOPGJcFuI5b9J7+mO4c19MiTkdAdOjhttT2I4Zw+J95K1lbBYHgc+6Bhmgh7E
	 b/RxQ1XtkIIXi+fVdw49vErxfOSKmt9XE32Rjdc6ZMppHFMUdu4bbnudK2IvO+4WmzsJS
	 9xmMOoDJn0xUJdPaGFQtbsgnZB2Ff73UbzZSLa7y+LCOgFGPL6nSR5jxAOrKuEr+eNOBC
	 gmWxfdhN8nyqTG+bt5NJvesjbtip2kOjnYLCIN/ziBKi6oFR6T2euXq1tlj7o8+7haA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944186;
	bh=4owIMLDwrrfFYj4lAhZC2xeEo1f7IZ+ZB3OpawJf3PA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H4MO0IAMKkKtdWBueX/D3cTa1975eD+A9zw+sDvBEDAvubJ5OrO5obUsCgJlm2aFA
	 IV2seg8QhgnNROZXXSodCQA6Ng2Z1bBxM6JcGSVzOqlou+YvXm7pyS2lbB8QLBTYat
	 Cq7JcoPTFjAzB2r9siXwzRL5jSpCk+0zwJdwJwCyaWPyGcrtDZrcUGdxwfuOa6xNjT
	 6BgDpEzNMhaYXxNIb9pkHZ197GHwP26ncLYWYuS1/2xx99jSAM5F+v6FMwRQIAnVJq
	 jf6Bvdw0/xYSHGCL8/y6Vg1AUdioJx0OrJN/Rmj5ka5BH+GfxlFloDGeESvlBP1Q3c
	 y4KWqBk0S/AKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DBBC582068;
	Thu, 10 Dec 2026 23:09:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AE1A3426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9FC4B40149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kC6Q_-9yJ9Vl for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E0CF040658
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::235; helo=mail-oi1-x235.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IUJxEfg2
Received: from mail-oi1-x235.google.com (mail-oi1-x235.google.com
 [IPv6:2607:f8b0:4864:20::235])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E0CF040658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:30 +0000 (UTC)
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-4af81963f35so63686b6e.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944169; x=1797548969;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4owIMLDwrrfFYj4lAhZC2xeEo1f7IZ+ZB3OpawJf3PA=;
 b=IUJxEfg2AyNi2t7hV19xNaCIldgW3ZIayWZIfkOIOPDfhZk3kvouigbMPeGqGdCbG9
 8IwVXK/ZUb63oxxF+lajsiAnFDu5qKzJCcdj/qfV5cemMl/+jbeAcMtnLwJJoqiCCsr8
 CQDwzV+2Lbr53NDxTCT/y+tmkOCkquProWE28bowLvTSGyCI8j6GnMV2ZE/TKBMeOkPO
 XKHbWeAx32lIg+b9KF4U1sGvW+P1F8iGHEMLX9+Z9gX/8xz3HLKXyXtJikWR8JdYLMXP
 lhTu2WvmMIjna65X61Il8wbiYHZRQkzbzpNIFW6Ol8n7l3XKzVJgwlaMauxu+nZCq+1N
 YGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944169; x=1797548969;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4owIMLDwrrfFYj4lAhZC2xeEo1f7IZ+ZB3OpawJf3PA=;
 b=jUOWmYkodiFuVO4o59VPwntpgc2zh+eF3CHK715rLvnkeoBth38btAlJtFh70jZuO2
 1pH4crkBCteZ6K+NkOOqMbirN6Lm7XYv62gm2UPSYHm201jk1SBjWNbdw5s3aXLhefnP
 +p+DSVTGU3tgE2jUy5hE1NMBAnmXYVjtnXzRZZvX0jfBd70yS6+wCdnUhz5SNpuW3A3o
 BAyBNCjjUjxIeU79bLwvKTUlIvQhfiXy3QItyEkRonFUGFlj9N34q3N3iCdUYWQDMwXY
 t76559RnRzfrs6slyd/jvVHWsEisMIvZBqgPNfEtmCFt74sQJq1f20EmU9d8fiWsN0bS
 N78w==
X-Forwarded-Encrypted: i=1;
 AL+hErFEVRWrQ2FDPbSpn/yAK3WMt9otRmIJeTpTNdwiRAZrnuwYQmhmw3scaNf2YgrXKYvDr6hMWzw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+BWvvBwxUTzg+cOCbAJTLwFZ4MUvo8FQAlRbgyghA1cwOrP6Wg
 0FegJC9oCuxJxglQmnbiNBmfQsN2/d/BwxOnW5gYilmZQOZGrnqYoGj0
X-Gm-Gg: AZFdTZej+Jq6j6eCsVFcPREcZxRVjOQ2hQjADodhYiJTjYTH9eBFD3J1X7Ue3Bc65iW
 FayGwM38p19N0hLJNbpR2jnsSzPNxVXcsUsph2MGys4QTL8p/elUwHmfv0nfGKjJwaxoqN5OYgk
 6Cp3beb0V/3m05CfJVu/SVcKDSYw504/a/IepOYUFESfsQ9PO0iuXYXAITmOcZBGwlGTI9xFUfJ
 VU1a7CG6fq+OdkxFMk9xaKlYCJ/gVR4BXN1TthW11I1Bl/8muxr2lhGpk5Lid4z5wrj/6F6psB7
 huAHob8iusvCL8EIf84Bq9Nzuz+B1JGOuxjF+2tXouAcOe0H3qzK1jBEPSZwQAPg11zniUSKEq9
 wTnySbFNO2596cbQks780cMOUCMlQZFHcwZOYIqv2m1tMzV2wDxtDq87oLE51+HpMjyohOOS8Cp
 9SAkJ5HZ+JgU+zdhVBb8tOrL+Y7MRprECwk8KBYvifEwX07GaEi8V2WV54ow9oXOPnvsahOlLZh
 txjwjRZPwbYpaJq69MHKzk9rcS47oOE4LlmIJiECD69Cy3/qB5+tM+KfagBeZs7zqWFtaxf0MyE
 wOovDIwfaDUxawTBQLkO5fmtwoMGImrm8JcpnxLA1qn+7HYoMUl/kVxmvDOddd7MWS1ble2A7G3
 WjGrEM6yNaFGoRyQFnG5vjwxrI/d0xjIKnWANmb/jaTedu/azEMHK7j5tURWB65UY7Yt2v1Tl9L
 MObvV9TLB2ULjdO8kSp+vZ19PcoKIHFa4LQi/CqR1Nj/P55mvu3HCgRfCeL5a27ivPEvk2yD/PV
 FA=
X-Received: by 2002:a05:6808:1922:b0:572:dc48:b77a with SMTP id
 5614622812f47-57fc609669bmr1106582b6e.22.1796944169559; 
 Thu, 10 Dec 2026 15:09:29 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:15 -0700
Subject: [PATCH v2 13/29] mtd: nand: sunxi: reject ECC layouts that overlap
 the bad-block marker
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-13-d1da81f81c67@gmail.com>
References: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
In-Reply-To: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
To: Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>, 
 James Hilliard <james.hilliard1@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On small-page 8-bit NAND the core looks for the factory bad-block marker
at spare byte 5. The normal sunxi hardware ECC layout only reserves
bytes 0 and 1; on A10 byte 5 can contain parity. A good block could
appear bad after programming it.

Check the chip's actual marker position before installing that layout.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 8 +++++++-
 drivers/mtd/nand/raw/sunxi_nand.h | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 356dacfe08d..ee27bb1de99 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1903,6 +1903,12 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 	int i, j;
 	int ret;
 
+	if (nand->badblockpos >= SUNXI_NFC_BBM_SIZE) {
+		dev_err(to_sunxi_nfc(nand->controller)->dev,
+			"cannot store bad-block marker at OOB byte %u\n", nand->badblockpos);
+		return -EOPNOTSUPP;
+	}
+
 	ret = sunxi_nand_hw_common_ecc_ctrl_init(mtd, ecc);
 	if (ret)
 		return ret;
@@ -1916,7 +1922,7 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 
 	for (i = 0; i < nsectors; i++) {
 		unsigned int user_data_sz = sunxi_nfc_user_data_sz(sunxi_nand, i);
-		unsigned int bbm = i ? 0 : 2;
+		unsigned int bbm = i ? 0 : SUNXI_NFC_BBM_SIZE;
 
 		/* A zero-length entry terminates the legacy free-section array. */
 		if (user_data_sz > bbm) {
diff --git a/drivers/mtd/nand/raw/sunxi_nand.h b/drivers/mtd/nand/raw/sunxi_nand.h
index bbb7a114ef1..8ff111c0820 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.h
+++ b/drivers/mtd/nand/raw/sunxi_nand.h
@@ -178,6 +178,7 @@
 
 #define NFC_MAX_CS		7
 
+#define SUNXI_NFC_BBM_SIZE	2
 /* On A10, the user data length register is 4 bytes. */
 #define USER_DATA_SZ 4
 /* H6/H616 support at most 32 protected user-data bytes per ECC step. */

-- 
2.53.0

