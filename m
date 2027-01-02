Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6FB606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 17:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bVvOL78p;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XsCpHM8I
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA904406A1;
	Sat,  2 Jan 2027 17:29:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yg-ET_H_wRSg; Sat,  2 Jan 2027 17:29:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6DB7C4069C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798910996;
	b=n8AkvIRTckqqTarCEMGSTVEviEkj28q5YSI+rKfBbvWX+RPkT3EdqxQVi9XOVKNbRoFT
	 U8a1ekVi7iVlo2nHrWUChbQDiJIb8az/QdQireusPkzVs1CmjF82fKGZKfltsbrM3TOIc
	 AKu5hQxJ98U9iGRJSl97T/VkTstRvdtoQYaial/VSdu99HQzPBueefAQw88eT8XZn64NA
	 bIT/cwiVcTbBIO1YHygS4vQQkKTJg/xDJVPGv905FvXArz7wGpKRaJ1xtJqS66JX7XFCk
	 2Etwku2uWgTZx0KWKyNwjPEh3hNlULDXotKVkb4r8mNjUSqjd3IR6lM5B9rOUdWYoLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vXpd/Jb6aLK5On/SQBujZ8bWk43RybNaXVobaiBsves=;
	b=K3yUjDM4E99TFq/EAotQVfNEJW3FDZgaTV85F+Go+qCe/rhNfKbRBCSUmJJM+3FM2qeV
	 D4T8DJr9n6gpmeOxqPpPbUfa71SFMucQdpDD/1EgrsVaecEFDNRlfIYigWtSTbFbp/oGZ
	 XUslyKvhyxKeciMP46DrDYRztLeL6lNNGU/SQMIYkO1qXf7H1LLgIXIcXrdeTQOHMIZ54
	 XZ9bbyRaqd1Z7SK8i08YdTrvz8DWEY7pvnkol9BQpwe0GdFCmANn31YAmUkoRwNnrQrET
	 NdZ3EHCk5oBqix6qwsSGBapWQimF8kSwTOvG0J2wu+PvtzReVWTFB5tc1xnzAvQu6kw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798910996;
	bh=vXpd/Jb6aLK5On/SQBujZ8bWk43RybNaXVobaiBsves=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bVvOL78pla7hApabf8hY44aLVIE6DvbBxGQiBtM5dpIAftGogtr2ZG+HyBou0FEyA
	 //nXd32ocOM7AZD7YubLaGZQP+YSrArHVCOEXe+qgt4ffFGZtifZJ/5QqDWF0Hd2cI
	 xgYvk8RsgXFxYGuTwaKxhT+KtZPbSHxlZJuTMFn0po36X+iXKTC4fAeAZo0JYFJWR+
	 WWJeOXrGl4YPi8dOkU+t7/unUjY0RYH7MjvK25n7nnkMbkrzqgEvafnSVcVcAuQdx4
	 3Rf2GWylYLyS3t4o2/d9BKNNNscWBlFCI3Oc7ZlpMOOoJIxby649Vbu8qeP8j7Dhfv
	 13Ql/DuvNhsuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6DB7C4069C;
	Sat,  2 Jan 2027 17:29:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A8B62DC
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6B031605DF
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G6LUSkzqz1_H for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 17:29:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7F8A2605EA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=XsCpHM8I
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7F8A2605EA
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 17:29:48 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4f221208dadso369435f8f.2
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 09:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798910986; x=1799515786;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vXpd/Jb6aLK5On/SQBujZ8bWk43RybNaXVobaiBsves=;
 b=XsCpHM8IYxWMkFVFCqtmnAQbATee8pF0OOM47pwP4lQqlyivLNjOvGBw7ySAKKQ6w2
 JOxbqY83r3MtNXpANZfHX/xViXHyPscuCTDBKUNwYvYydlbnmbSWBNqFRGQy8eukvC1K
 5VPVcBoo9i3R1i8s33RnSFvyd3rt9X6YOJNVs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798910986; x=1799515786;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vXpd/Jb6aLK5On/SQBujZ8bWk43RybNaXVobaiBsves=;
 b=GNwPtiMRWYuFR4yI1DJcVDF+9Zlnj6AapZUFu2tdFPVdbvU3UJ4nJRB35j4jy9Yzzo
 8qDt05x2WHMb7p5b7umsiNZA7Mumez9UnvSutxM1KZvX9zCEqFOFhhaLpN0E32g2svFW
 EEeNwh/lhcObQ7PCrSPVBvRy2MGayp7lOij+APEHzQXXMskwCQ5xVpH6sN0OCwylv5+X
 IS7mrFhpOACECEVICZiyv4E0mLxvHuxMIH+cW4+PYLTJHYfcmsrHguzW7y2NRbSnLa5B
 vVlKzYaNdxUKjl5kys99wZH/79zcd3bPpimQaOxeZLIlvWA4wVjTvLG+rcYvw+Qfx9It
 Eg8A==
X-Gm-Message-State: AB4q+uHJCk8pi+iQE6/aNjH/g1V1hpUtFhFpsL8wPXzYGXZurzRApz76
 CNeyYRYkordJ2b/Au1R0F5oL337bn333+kADgcSJqsh0k8Mg7NmMfKLDhGCmT7zcza2/C9d1f1o
 zEh30wUM=
X-Gm-Gg: AZFdTZcckJIMrbRDTrf+A7mgL5cv/flZ/2XRzJ5Hh11hiqrGH4TiU6PzWwgRHaR4W0Y
 vUBmprxclth0oH+uAhg3DHR6NKB/D7AxoDOTIX84HSZKVy+cDCuHRbibW+M4QuZZ8sUO6Q9e3ck
 1EKO/qI9sFaD6FYEYvybwu2tAmvgiBjjyv56PgFyKeVgDfqPw9ZM9Lj5ihE24rKg8uFaHc+43nl
 0CIE5f+utga1jmloZgeSN8Qum2doQcF1Ya92KWgB8Virz2oQgyxAtTPBRuksCYv0IiTAZitSf6P
 gqlcToJGPdpN7lVVcwAGUiQE3WcH4PilQtLNicarpAc9oJIMnTuxD1DAnwc2dm/YarkIDrFfIXR
 MCBz4tinQjzt5N/gtuuCiMlW1AW+Ob0Txzfpbl02m73QCXWIw65+t160B9oTVBxz6ayWSM7jvQu
 uJYJh86zHwglS126Y+bTJKtZ/X1IUgQCPt6Vh8qAjcTqEgJDQOf++qYu+TmzPBKNEhCCRFrVt9C
 kMzJKzIV12HL53B8dq7nbOt3R6iy2Z02mFal/zkrqHqlWN3xg0NCq8KapJdHrCawUSq+iHbIBDr
 iEMOXRTIwQnSAF9+1YIk1lw+sv52NaiYHf6l1CFGAAYDGonpsMX9t3e32aTLnZmJHdl+15vnTmL
 ekj5u6XguybfUEO+6a41yBCJUraKuYiWoy7H4anx8sLEIxm3PatGONbhBUR1qGJpkzeaWayWH0h
 vlnoEa5GA+K4kaVFbvIFCu3RTgpWfsp87xHWDEciyUDzQY2uc=
X-Received: by 2002:a05:6000:41de:b0:48e:66d0:664c with SMTP id
 ffacd0b85a97d-4effbcc015cmr59945061f8f.15.1798910986540; 
 Sat, 02 Jan 2027 09:29:46 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-95-237-97-23.retail.telecomitalia.it. [95.237.97.23])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f2020aadb4sm5587347f8f.16.2027.01.02.09.29.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 09:29:46 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v6 7/7] clk: imx: pll14xx: add 63.861 MHz entry for PLL1443x
Date: Sat,  2 Jan 2027 18:29:19 +0100
Message-ID: <20270102172923.907086-8-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102172923.907086-1-dario.binacchi@amarulasolutions.com>
References: <20270102172923.907086-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the rate needed by the pixel clock of the Sharp LS068B3SX02
panel, used on the BSH SMM S2/PRO boards.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Fabio Estevam <festevam@gmail.com>
---

(no changes since v3)

Changes in v3:
- New patch

 drivers/clk/imx/clk-pll14xx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/imx/clk-pll14xx.c b/drivers/clk/imx/clk-pll14xx.c
index f9fcec18f9f8..7ed7faa4e9cd 100644
--- a/drivers/clk/imx/clk-pll14xx.c
+++ b/drivers/clk/imx/clk-pll14xx.c
@@ -89,6 +89,7 @@ const struct imx_pll14xx_rate_table imx_pll1443x_tbl[] = {
 	PLL_1443X_RATE(519750000U, 173, 2, 2, 16384),
 	PLL_1443X_RATE(393216000U, 262, 2, 3, 9437),
 	PLL_1443X_RATE(361267200U, 361, 3, 3, 17511),
+	PLL_1443X_RATE(63861000U, 255, 3, 5, 29098),
 };
 
 struct imx_pll14xx_clk imx_1443x_pll __initdata = {
-- 
2.43.0

