Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFC0606A33D
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K8rYmB3U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jamTba37
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 11B4581107;
	Sun,  6 Dec 2026 12:43:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mxZPm1W_6RZg; Sun,  6 Dec 2026 12:43:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 95CD0810D0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561009;
	b=PPqjsCjASxeeCszQYn6F5/EUNLInakMIa/Qliz6t7LMQl3plM19W3ktrI/07qmCB1Tqj
	 HgaKsnHF3RBe6Q5kGVdCi56g8pfaaQU9VsHhvtJhpFNVCuVFfwhRO6H2kfFMhmRxrh/yN
	 uRj90BdI5qClUiPjcWoBT/Upxdk/yDT433AHYRxAP1FgpsjN+1+6l5ILtKTNJ3nK7rvMm
	 TG1VxfwhrJbW6dErtnSKKN9KQ8md15wMSfXU3PwDhlNUuzpOW6isfQUcC5tAMGkXDHJvH
	 WBkcWlfhak4XqkO4rcQgYqsHy3r8TiqB01jOJhqz9XlAUP5qhpsQbM0TEEtpsXVbdKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561009;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=q2ln1fMv70a7NNXKzDL37QbSZr4Tmr+x7WVigVVfq+o=;
	b=qS7PGyYbM1ti8vxoiVVhjKKlF3bF74BjOnL+L2d2oUbm+43ySJIxu5CaUlzR+oCZvXtJ
	 L9fGyH7Ud12p7s1R3RZxs/e0JPULS6dhSsDrv7Muez217AWtaekSW1WOyr7JQ4lcIN0+I
	 NuSowtXY/7kSlqiBmaeqPfnL6l9HvdWU+vFIVlySaq5VJcIz529GbgNM9YnCPkWVn/uZU
	 Xa2wj6jemTBwWI88gvFCEG1xaSbg9PCj+X+SSmSbkkJbo4j4qVrA0+X98P3hIso82EF3l
	 bpDVZx6ZiZnxFrbUVYxGHDZp1TUHB6qGSBxqKwntfgtLVhM+sdPHnGgzwRIgvOftR7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561009;
	bh=q2ln1fMv70a7NNXKzDL37QbSZr4Tmr+x7WVigVVfq+o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K8rYmB3UHAdBHdY/Gsnpu2E5IlC4iisU+gS04K71R+MJaNdKMRtFv1Og1fQGAbVTo
	 iKXJOBJzLrKN3xd76GXaiyx1OmG4NsLGzZO7WeptOr9Y+UMpSqKAL6DbPILKoPT9Zu
	 OpRtM8JGlvgcYGvM8GSuK4EqVDbwnApgfY3DoXL+qjFZ0aNgcBZ9by7GaqPfP+pji6
	 ace8YK+9fOZwQFy0KHWVFkyFt89YhMXgWLYuGlw8s67L8JYUCvWJSi7H25ccVn8GvT
	 0NJkhFlHrOgHU/32AKcRJWD7U+Q083BcPzCmYc2wQHjmFooLmDjoi7QHA10BvCysvV
	 0fcuC7+BCJ9TQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95CD0810D0;
	Sun,  6 Dec 2026 12:43:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E263325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4BC146061F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P53dy7m5p2cX for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8685C6061C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jamTba37
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8685C6061C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:20 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-702fd86d674so1938668eaf.2
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796560999; x=1797165799;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q2ln1fMv70a7NNXKzDL37QbSZr4Tmr+x7WVigVVfq+o=;
 b=jamTba37IY/+2Eau92sM8t/LzWEK4BP/UG4aYGgdyJJDL4Bzm17wU2nI9sXQEjGEJW
 QLZqVGw6Wz3DVQAZrCYARAyshvSbUEu1yfirNufZsj0SzzL3rQyP+HjcaCRP8338piKs
 ykoY73xuSKdNTFpuBPaZqjSRO5uh28qc2mz3YHh/bkkOhxIpTb41qodhWpVhMopNNYiT
 uzOq8e2Ny57gX2Cu7PsxBYFMoXN32ie6vuFR8m0PogEJONZHCaWrBc+OPv7RDjIdS1T7
 H9uFtdTcFBRmINO6zHmzSnbg8qUCjxpw0zwgebbmJHrWKrJNmr93W2+d8NFn5toK4qDL
 knvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796560999; x=1797165799;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q2ln1fMv70a7NNXKzDL37QbSZr4Tmr+x7WVigVVfq+o=;
 b=a/+3UG0Ik5MPsQ2WMfDPqdmeJr8kG8IaHzHJyDLCvvoMxqhwC5Nbk7yf/dBAT0lneg
 LcqaKPgG/5VOfUXvGtnHxY13WXLZO1kXyq8J6KIQUPJJYDsPr72myp0sTAiM+xK0tJrr
 wepHjad+652n4Xcq4sozvZtbxYWH54WE5HXTakm/QRL5tE1W461SjgBg7GdUn2wC48jy
 PVVfRqt85RnuvvO7EaDJ7gyOrEfmoelo8sAnCkr3qvUYo379wh4mEbPATfNVBazeTFB2
 IxSt+LhfYAaUnfhMsM+RtYxW5ZhPzHl7VuDAcVwOT3WzzkloGsAv052fyIjJiS3RrUmF
 nwVg==
X-Forwarded-Encrypted: i=1;
 AL+hErEDoTnhMpIhsHsNQxKG1WVlGwjk89OgTZgwEu8UDig4Bb7J01FaNuFuLyoBCFLXgPj72zm/jJA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8aPcfzN9FmkSwkCEHOEPoWFfR9BXbpImUZkH4kPgVKXsqNIjii
 tOZLQYBHmeHTz2hlRcJDsL3dEO892yJzdmFGS7uVQVqPhV0A9vnae27V
X-Gm-Gg: AZFdTZfO5tlxhxfA0dPBuwzxxa1YPwycqaTZNL1lYBYulprYr291tkjC+Vbp5y6dP2U
 BadbFtkuxdSBerBKjkBczbNYkYKeoa2wuJFRDv1G3AZRr5L3ajVnhP3Yw0BRji26srBLcwcBhq0
 hpup8gQF4dMYBneI9HTnxgNZcks+KPdbT8ypPn6gAMyGVEqV97zZvPe+U5/ft0rR/Mc1VcqN9Yx
 7BW6WM5bzjH9iA44duS4piDrtZTg/sbivAMkUZd1GKF0LWILIzLCFy6et2VhpRXQ8kqerv1gQvn
 KnLRSFp7dezfJpccYgNKYgTOcCPS3A7eaNCNOJEKIEyP8fwaHT8BtarIaIV5wMvQTPSGq8RtXPf
 yIPzdvOLgrMkNxvtZiQ0QsF21inwAKsStkoZoF+GiK/DZ/0baZi0+Rp0FUWdsBcszJjZ5+QKNVO
 4VMPTtq8OTy8KzDmbgYmGngZvWIj1YP7TDzbjeEBlNQ/Q00qr0imskLy7UUzUSCtQAuRkpefxVS
 WkMgkSqEji/hPovMGQUZ3rm4jdivA+jvVbKxD15Vr5hB6xYHHmM4Ds4hwy+OVtcbb1QIeWJgmtL
 d4COQnAzwhnJiUyc0xBiLQx9YdQzuqpsWhh0ZIOs7VtsA1Swwi8RVP2WPUdb+smBahqBJ+5pzAe
 6QO5oB6wocaE5Vnfd0ZYIfDBPMCyFLNf6jYWm9YErPvHQMcr8yX2jXPp558FSXt85G0qtl5htJK
 qtEckvTqr8NcL4SjJXzRyb/TZPrd1wRdmXiMQiR7F71DLSqxYdnCTb7qvYDVIpbydtqMJsAut0Q
 +0=
X-Received: by 2002:a05:6820:1517:b0:71b:d053:164f with SMTP id
 006d021491bc7-71bf21af643mr6503792eaf.64.1796560999470; 
 Sun, 06 Dec 2026 04:43:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:05 -0700
Subject: [PATCH 08/29] mtd: nand: sunxi: pack one byte per address cycle
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-8-0b50b0d379ec@gmail.com>
References: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
In-Reply-To: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A column or row argument can contain bits above the byte being sent.
Mask each cycle to eight bits before placing it in the address register
so those bits cannot change a neighbouring cycle.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 1c70623f31c..f5795ddca5d 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -533,7 +533,7 @@ static void sunxi_nfc_cmd_ctrl(struct mtd_info *mtd, int dat,
 			return;
 		}
 		sunxi_nand->addr[sunxi_nand->addr_cycles / 4] |=
-				dat << ((sunxi_nand->addr_cycles % 4) * 8);
+				(u32)(u8)dat << ((sunxi_nand->addr_cycles % 4) * 8);
 		sunxi_nand->addr_cycles++;
 	}
 }

-- 
2.53.0

