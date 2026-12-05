Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61230606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JocgoINH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUx7AW4j
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27EFB81FFF;
	Sat,  5 Dec 2026 15:58:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Al5Z3fKrLwpJ; Sat,  5 Dec 2026 15:58:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 389F881F56
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486337;
	b=ZvvF8EGJ5XKu31CwwNRgzpb6NEmIRS82IB6gIM1fkE1GtB3pzQx7W0t3hMkXFW8umid7
	 x4qbNngN6lPH0+MU26Qmls9NWxxV3rJo4qQ/RTxXVzuHg+gdARpdUAsdzNU8BBRRunFJQ
	 0Aco5CKS/ufcoU32mmsTIAPmpoKSeixx6HmQKaVdJyycX1gx4Y89NuvYPeUd0Q/ounkOy
	 EBiceNO1kxYGVrOiSY2OJ9Fdmuyj83lFqlMs5nJrntYh06Bc+oqVtV/+b9GBfzGZAeDWo
	 NZ8EUt+1VBawccOPI3AnTfpt56wAar8Nj3JrtQgYrEy6nKRaRzcXKnRpuzJEvca0/Sg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486337;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EFPftXwOXHg8785SvzBl6niJEZJ+NNRkBJsX2aCmtVk=;
	b=Gqr8ix+O2MZKz86b3FsgunNlrmAxtVSlMRdaUzaLrpZp65evwj6Tdi8iGsPCAb/3Ff2/
	 dwapB9nFdRvdDUxsrn4Is6AU+knNnm98wDnC6V4HU02owI0bEv/927DjRufZsxnGlXEto
	 mLtkDak6opkuxUViMCwm3ftbiKDeVvuc7fVBdKEuA/3eYOavL2Qy4k5b4A7VfuPcAodPM
	 UV4SjzfDoimHNlDyA0y2dPBuCFECr8b3GiRe9wj40aIuBqEDdxbYkLDwy3F/m8ZhpoWiK
	 Xk8zTEMCv3y8kgtJdiw7WxIS+vPEc16NR18sA+sBzs+he6K5Nl3aYif7dvG/pHjiAKA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486337;
	bh=EFPftXwOXHg8785SvzBl6niJEZJ+NNRkBJsX2aCmtVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JocgoINHKv6Mb30leSOU1E+vZnAMfRhGJnQHStF3qpRpH2fN8cdc+z3xR2aKfbjk1
	 g9bm4o4ot4pISFNrQ7N59yCtep26wLsC5JFkNNcR4YzArgCfF7H+Z1zbTe6bdlXq2E
	 t9MauesLeJUVrOepV/jC/T2T2ZMJLwv6MUfTrFN7x4vpJqeAQfZH9nsiSni2cYAIP+
	 lN8DmqoDEePjDfEh0YRx3V4gYj9myXkIdHn8Llx1G1ihFpNFPPb5X79leILC7gPIZl
	 YFdu42TlRRLHKwhl/AUiKSDEbOk+fM0dhHo7GGZ/YU7oeHxLUw+zg7+VgyTl72DGAB
	 ofqzS9QaV5B9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 389F881F56;
	Sat,  5 Dec 2026 15:58:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 221A82C7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 13275400A7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s_XQ9cJ4UhFi for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 15:16:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5A40040063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com;
 envelope-from=iuncuim@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=aUx7AW4j
Received: from mail-pl1-x62b.google.com (mail-pl1-x62b.google.com
 [IPv6:2607:f8b0:4864:20::62b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5A40040063
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 15:16:02 +0000 (UTC)
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso13488335ad.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 07:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796483761; x=1797088561;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EFPftXwOXHg8785SvzBl6niJEZJ+NNRkBJsX2aCmtVk=;
 b=aUx7AW4jBaY7XTliMfHqBc2TkapUEZER/b7YhSSqYfZCn2mrtfrwA7vN6GgX2S/xc4
 qgg7pACAu+06cJRTtI932/EXziu7fDCKzNyWU2Xoc7CltING2jaoaVfokxfiHft2bnCd
 jPRCBwN6Zy7QP0T40H8bhPAC5SSsRWrqfYl2RsSWOyFK9jaV/5dkcdoUFJxLmHJYgcBI
 iULh1ajG3zOF+wmWYauCZksiQWr5pCwpDoPqROO00Ljcgy3Kxy8jeumO0qMHXzmXP7tM
 ztgDlSi3Gq9pTovz6MAuU0xPb79Ciq3YKowli0H4z4gAwlQkwYqizvZqa7pbbwcin6CL
 2HbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796483761; x=1797088561;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EFPftXwOXHg8785SvzBl6niJEZJ+NNRkBJsX2aCmtVk=;
 b=LFqGexQ+4QgvQKGqto+vHpSpbpNBNaUJssGws3y4FOM08v6DryQ/v43Cgy1S246b4c
 7rRz82dliBmJqd1zvphpGYFCh/6KD8uQ1yPlbhAZonYzCS+lrqpXEnj655V7Vxt0BOPt
 dSPot3uL8AJ9T4gLxOqb8Nb5D19sIZnUOELswfepPK8QchM2d9fF1S0GXNQnqXGmrC8K
 8WqsgacvMswrMCQNbgGNMLtaRFZBEoJZnbI3OqAfdp8GoNe9JJBqVRzzO5yvNOkmvRym
 2kyEK9G0U9lCYy3ar4muBAHeeFP6agvEfKIKnayVC6xHhKIy2yPMCOyL0gw3RkQcDBOA
 k7BQ==
X-Gm-Message-State: AB4q+uEo8IPRJ8sZL5NmfEh+l7rSSRTgGkRIARZU9Vvv1izWXYQRu+7o
 b6gnV4Me1U4tJdFRvoqydQNGb5GmM5cYIbzxo5SWQqRdJDU6cN9PB4mEUa0dRSyH
X-Gm-Gg: AZFdTZeVkPBPd20eRywRMSScyHdwkMbA0Xl7RlPrLfboCIXQ+YX5Vkf+v9NMSexs8e7
 2+D0nIH9xHwHXssV8vXya+M9IOXpCNpYgh0g8rUMR2iUO0flXpzj2mC2+qkmlvNu/T3NNrA9ozl
 BByWmFEWrkR77pDBIEAubRTHrZjw2eDfHjGFoM4yLw0dkFinU+BlfrQcCjYGuE027F/4mRMbU3J
 BQMTcIfnA9PhIh/7IthId0DC1NXSBCXmOCBuj4jE9U98PpaQ4p+SHCP/bZofdVBUttKhZC9IQT/
 nEwjSDaBhVhpn1vTW5KW5EKVFts0JV8L89OSeCCrVj2L6wbXF+NAYzNaff+B3QyGpJysS8K51IU
 mcBtVgy0Z6HtEnI/DKVHrBHlpnA/F3t1RG69+h7iFGilO1SC013avXxWQCQaLKliq+yNBgmirZE
 0kG/kpd0P09tebFdWDzvSs/+zXAQ1OISYoYoGW7qqqo5W6r9lO66qRE+OjxL/l+J02a1rzcIvqC
 Q9+4/bhm26KWSlMKIuM0QuVteDjlOlQNlb5veUIFOaMjxoQ8H1UfsHfsXDjAk4dow4Ro0cGfiRh
 oaoDyIoW3XdpU1auUg==
X-Received: by 2002:a17:902:cf12:b0:2e9:5178:4e83 with SMTP id
 d9443c01a7336-2f1ba3045e5mr36032595ad.38.1796483761346; 
 Sat, 05 Dec 2026 07:16:01 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b7963001sm27110625ad.62.2026.12.05.07.15.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 07:16:00 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Andre Przywara <andre.przywara@arm.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Hans de Goede <hdegoede@redhat.com>
Subject: [PATCH 1/5] sunxi: A523: add missing DDR4 bits
Date: Sat,  5 Dec 2026 23:15:24 +0800
Message-ID: <92bc6bcfdb1ebca6c53fac4f0aa749d44fa7c70e.1796482286.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796482286.git.iuncuim@gmail.com>
References: <cover.1796482286.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:28 +0000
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

While analysing the vendor boot0/libdram binary for LPDDR3 support,
some additional DDR4 programming was found: the DDR4 MSTR setup, the
DBICTL enable, the ODT/timing parameters and the missing PHY CA bit
delay write at PHY0+0x110. The latter is shared by the
DDR3/DDR4/LPDDR3 path and was verified against the vendor
mctl_phy_ca_bit_delay_compensation() implementation.

The DDR4 values were extracted from the vendor libdram
auto_scan_dram_config() table (type 4). There is no A523 DDR4
hardware available, so this cannot be tested and DDR4 support remains
incomplete. Keep the newly found bits rather than dropping them.

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 arch/arm/mach-sunxi/dram_sun55i_a523.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-sunxi/dram_sun55i_a523.c b/arch/arm/mach-sunxi/dram_sun55i_a523.c
index 1ffb62863e2..e175fac4008 100644
--- a/arch/arm/mach-sunxi/dram_sun55i_a523.c
+++ b/arch/arm/mach-sunxi/dram_sun55i_a523.c
@@ -881,6 +881,7 @@ static void mctl_phy_ca_bit_delay_compensation(const struct dram_para *para,
 		writel(val, SUNXI_DRAM_PHY0_BASE + 0x104);
 		writel(val, SUNXI_DRAM_PHY0_BASE + 0x108);
 		writel(val, SUNXI_DRAM_PHY0_BASE + 0x10c);
+		writel(val, SUNXI_DRAM_PHY0_BASE + 0x110);
 		writel(val, SUNXI_DRAM_PHY0_BASE + 0x114);
 		writel(val, SUNXI_DRAM_PHY0_BASE + 0x118);
 		writel(val, SUNXI_DRAM_PHY0_BASE + 0x11c);
@@ -1319,6 +1320,9 @@ static bool mctl_ctrl_init(const struct dram_para *para,
 	case SUNXI_DRAM_TYPE_DDR3:
 		reg_val |= MSTR_BURST_LENGTH(8) | MSTR_DEVICETYPE_DDR3 | MSTR_2TMODE;
 		break;
+	case SUNXI_DRAM_TYPE_DDR4:
+		reg_val |= MSTR_BURST_LENGTH(8) | MSTR_DEVICETYPE_DDR4 | MSTR_2TMODE;
+		break;
 	case SUNXI_DRAM_TYPE_LPDDR4:
 		reg_val |= MSTR_BURST_LENGTH(16) | MSTR_DEVICETYPE_LPDDR4;
 		break;
@@ -1363,7 +1367,7 @@ static bool mctl_ctrl_init(const struct dram_para *para,
 	setbits_le32(&mctl_ctl->unk_0x3180, BIT(31) | BIT(30));
 	setbits_le32(&mctl_ctl->unk_0x4180, BIT(31) | BIT(30));
 
-	if (para->type == SUNXI_DRAM_TYPE_LPDDR4)
+	if (para->type == SUNXI_DRAM_TYPE_DDR4 || para->type == SUNXI_DRAM_TYPE_LPDDR4)
 		setbits_le32(&mctl_ctl->dbictl, 0x1);
 
 	setbits_le32(&mctl_ctl->rfshctl3, BIT(0));
@@ -1481,6 +1485,12 @@ unsigned long sunxi_dram_init(void)
 		config.tpr12 = 0x22222723;
 		config.tpr14 = 0x48484848;
 		break;
+	case SUNXI_DRAM_TYPE_DDR4:
+		config.odt_en = 0x97979797;
+		config.tpr11 = 0x9a9a989a;
+		config.tpr12 = 0x0e0d0a0c;
+		config.tpr14 = 0x48484848;
+		break;
 	case SUNXI_DRAM_TYPE_LPDDR4:
 		config.odt_en = 0x84848484;
 		config.tpr11 = 0x9a9a9a9a;
-- 
2.56.1

