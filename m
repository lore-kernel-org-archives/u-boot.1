Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0577A606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UAOXn5su;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyssEoXI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CDACA81EBE;
	Sun,  6 Dec 2026 12:44:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ig4iPIrUcxvg; Sun,  6 Dec 2026 12:44:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5027581211
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561047;
	b=cl4mGoOYJ00n/f1rsJKFZFPPru08QVsSkYFlLqD4KeBhlCeVpZNdGBhxSkukjozr+a40
	 3HI0IgfugUvpkmRWB46Pm0paK086JXwoa1/vT1PUR+BOhsdwXwzrkIZpLKH2xM6W8ZKJ7
	 Rvk4gjP548w8FDGjbHabb4F56GGGXCYDpAxh2Dw/xMRy3u758Q+Svnfot2uHHhNgdxcWl
	 8IJnLWGGBLNBslJU3ymC1+cJ1knxGIHvCXZCgUSyWh2fkSCLRM3saxbLC6EsFNPwbzpqM
	 vk/ATaI/Vl7n2ov9oUdk0a9Q3nce0AwRqoNAigdEEFQheTC0xvGx4NoHw0ErT0G4sQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561047;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ujV0foOvK+RhIFE1HocHKgAWvXgesuYhb6deRDsaKjY=;
	b=RWkMerbHn3B0Hb3U7anMDVIj5UVTzmSuu4eyvqQqjZPqaRpL9GRC7pfe3DIUmlganAJi
	 7MGNL2k2Gw9mXo9fcwmYJs9PqIpUJlfx9Cd+5P7mTx5rj7pwaer/evHbZ32/d6scHPfTM
	 BhbIUIXOWJDdO2+XuLww7BwVH4x2aonBPC0u+y7hxqGBGMPF7yrMfhow8gUsDOhIOuclm
	 5vIUv7eMAYolEJWIBaU58V/8PhqQe3sixrEqy2vwOKJsk3HH31fIJJAhBrsIPUJHk5sUk
	 PHRzFPOYBGmJpFe0T9jHdZhufpiUkE+MBoQu68yrZGZllKvnB9Uj8dVs4Z5BznPA6Mg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyssEoXI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561047;
	bh=ujV0foOvK+RhIFE1HocHKgAWvXgesuYhb6deRDsaKjY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UAOXn5surdN7ugFv6Wg/CDGtJUWRniUvrSRuSxxU4VYSacQvBwPmMxpYWgeB5UKKV
	 eHmk51OE5zSgVeLqESHOx34sICb+GM65q8AxCGSMaHIqv8JgxnzbqcQtuA2Bjo1bmq
	 klwKK1tqehIIIFC1Cl4ZtSsnkyyzCQbwTgP3v4Zbupz59DP3mp95HBXJR+rbW7OUhL
	 fDtlY4k7zKWA/cUuBQVW02XTZUnKpO3y8/R7GPpqAO2CW4Vs/68qIHc3WFrud+Qss7
	 ZgsnbsIOUcYfvcs8cVQ3S6R1B/vYwH8Q0dPwNKWfTF8d0HO8+PbuzpE3o6xWzliL8S
	 cSE3ucineBDwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5027581211;
	Sun,  6 Dec 2026 12:44:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A582876B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9D1398120E
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cxyIuoepBijv for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 69CEE810F9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dyssEoXI
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 69CEE810F9
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:47 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71ad2c6491fso2066117eaf.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561026; x=1797165826;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ujV0foOvK+RhIFE1HocHKgAWvXgesuYhb6deRDsaKjY=;
 b=dyssEoXIuXjnUAyqliv2Bj4iy2Krl6+52r+esCNnNJzWt0XMOTM5psShOFeXkOjTDA
 pfJo0IGz10ndGFrVWoS0L0IFJUsFxUJ/RTZpnU6SFXkLYJANy5JJ11/KC5IkKDhm+qgR
 3x6/DcsQ53qNhuygEZtYu8sIyUHOAxU7kwEaL6eoOumiWNCzHGr/OrxCWN+m8nK4hXSK
 W81TkeAlbbVp9Y7CmSbLxUp6LDN8iFS5qZkRtz+sbpnPISwgccQdv0cxCj6wknctKPjB
 ZpQC5GWogytSon4SIjUFzjY/egGq9KfBIpgnpuufHPd2xfzfLzC6vJ6T+KSYAkcuD/ej
 bT5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561026; x=1797165826;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ujV0foOvK+RhIFE1HocHKgAWvXgesuYhb6deRDsaKjY=;
 b=bAAjEv16ZBjhmh39opScdRQlqg2ILipypQKyrfG1W9vvpNzL87fdXsMckF658MRCmo
 foOgpzpNmzQObr3NJgJUkRwSDnVB8J8doMQ4/vHmtiDZ6hBsjPAv4toCq9krmqkysGqN
 BwIxwIThkITsw7DrP2WefYo3jAuu6sq8W0CzSqEGRXnlhZh4dPBO4LIqYqSKmnHoV5Pv
 d/Fj4MIsNDsdUI6pT4dl8yg23rj27PXyZGgHuluZ0wLkOJXeRaT/yta2Q2mqKd77LlaR
 b6rNiFBp/nPDWO7knGIOQfgKkkr+Nz1WAxXON48apZe0hDw5BwksEkoaZvecejYL3hfk
 Jmfg==
X-Forwarded-Encrypted: i=1;
 AL+hErEC664JDdX7kj6d2wnOiMWs8DZIl3HAbgF39u50GntRpPlZ4OebxU/hwd+NebAFJmkc6wRhkYM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+EzloFqEPqfaUP34SsMaO9yCxuYkDdo0Foipu06gIWTUjq3bOe
 aA3kGTKSEY2h3ZOs1/z6vCONOInRRzxOKk1BOEIL7YNoZaF4uLlCP4vF
X-Gm-Gg: AZFdTZeKQaMuUulVFsfPzXRBL2PG8cv3uWJAFy7u2V+0uMjJ+s23Huv+1erXAhzgzKB
 +5Spli/cpW/ZEy/r4223NbDz4Js7Qd4Skfs8zuGuMgxgSiWE1ToEqfSRC0RvQyuu576BdBm2M04
 RW54gcY+pPb4MXWHATX/EFy2XOYi16fq6Xd+cq/eBztOwUOQuuT7a199t1I7Hi0+Be5QN+FBVfi
 XZBl+hwAfKlr0loEpg5IXBN9PT0JRc7Z8mtKVPznD7/du2ja8Zzzb9bwggbBSw4/1XJZjEWRsWI
 fRdawZyhfj/WeolB+5eZgveVkS5byaH/KjtWo8Eq+aaUduPUh3ybssh30749OTSGD6AnPNZeLYS
 bC1MIv5qzPRT7gGvjjtIMcsx5yAEO3wxAAxeb9ZPNQ+qks35JbiVg+DoAMhXAJrOxuQLdSwNkyc
 v1uE0kQKv/lUxYYFuvTUQbneLSmPIfwB3/uPyqj6pPl39oQmxh3fllb5b5H+JIFYRePuWHl5csG
 IBQjt17fgu5idzivv1fo8VtDgThac0FL2kEWEEihaZzXHDIdBM/PsU8zdTFU8wG4NZDIduDMt4W
 UoYgE8QtNX73l/5tVs8LWnKOy7/WPUgamg8m7PJyjl8dWfhAj4aZzU+NlgQ09pBe/Kjzhxfgay3
 Dhzu1cWqgBQOCWIVguSI8KHqcmEW/YROnq88sXfYgkCW3MLGamzKf7AWmnwREdk17G1yXahngug
 BMEaXFglAkDV5O7D1xu5KyvtkMZtAWEGadFWRJw90enJdiIHQh+gTsYw==
X-Received: by 2002:a05:6820:61e:b0:71b:8112:ff69 with SMTP id
 006d021491bc7-71bf20875a8mr4185527eaf.37.1796561026214; 
 Sun, 06 Dec 2026 04:43:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:24 -0700
Subject: [PATCH 27/29] mtd: rawnand: bypass the corrected page cache for
 raw reads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-27-0b50b0d379ec@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A data-only raw read can return ECC-corrected bytes and a stale
bitflip count if a previous read cached the same page. For example,
an unaligned normal read caches the full page when the chip has no
subpage reader. The next read checks the page number and OOB buffer,
but not the access mode, before deciding whether to call the driver.

Bypass the cache lookup for raw reads so the caller gets the bytes
from the raw page accessor. Normal data reads can still use the cache.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 84a0af68cfb..6a5640a6e16 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2373,8 +2373,8 @@ static int nand_do_read_ops(struct mtd_info *mtd, loff_t from,
 		else
 			use_bufpoi = 0;
 
-		/* Is the current page in the buffer? */
-		if (realpage != chip->pagebuf || oob) {
+		/* A raw read must not reuse data read with ECC. */
+		if (realpage != chip->pagebuf || oob || ops->mode == MTD_OPS_RAW) {
 			bufpoi = use_bufpoi ? chip->buffers->databuf : buf;
 
 			if (use_bufpoi && aligned)

-- 
2.53.0

