Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F808606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X7P0GtxC;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sgOuRzPb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E54D60F35;
	Thu, 17 Dec 2026 12:28:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aoqm9bX5BrX6; Thu, 17 Dec 2026 12:28:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B586760F28
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510503;
	b=Nk8BeBWPp+hxgtpnlVmfualvSzocvpU9uJJnFEhotf+cdDLo1Pmtji8XSLiVG1Dw40sN
	 9wZtTFZwCy9wbO1UDtFVtKMPgDu3lMUHEiCLu5ERLhSr2mHmHmyzkTavPYLYR28XaUtYk
	 TvGiUNYgEGh6RcRmBBgWYyqBxei8Bs29foM7g9Mu3/jxYK7v8Fl1yV5tT7NQbyy4jdrMc
	 IpuMi/Qd/0C40e9y1C1/oy27N8lU9wpoSQ6jWcaHOxbUY/2Jhoug8qm670Fhcp6AiHf0x
	 9HKsokdAn1iHDHICJfQOPtVveACo02ji73Zhoi4/Bh0FKuO2A+iZuag4elwdnd8ClWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510503;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=UqqWYeEeGNmBLNPX7UANWpHxb/BwEESJDY7tATjmZ+s=;
	b=p9TVCTgoS7H+xXk6IBKZYFueCNL23qu36BwFP+ot5jlPoxAGaMw6OYEnBcTyJmDzKpOK
	 T4TasGZFe5z13XEiYzZn/1Qqf8o1mEplZjsUNbykNAAakLVZfuMP6WpIc5qMjJpyHSmoc
	 tz+swxiC8icJeHk1CCTJVBiq1fseT40uJT+CDaHOme1E+M43VJsozaOH4VRk5xP8GrmHw
	 x27Nn1QiuHy0Siq1aCi5Y6z8aGZWbsyHZVPl8hANNtoXCdj/mUDVbJhHVzyZPoJRLup3f
	 y1I2tX9iYJ6OuAo24z0KEyxvcyThba8rII1h9RaYKoIqPjatgsyF2QhIZ7vLj9sQPaQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510503;
	bh=UqqWYeEeGNmBLNPX7UANWpHxb/BwEESJDY7tATjmZ+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X7P0GtxCB5Pt5/AlY/sWPdtfPnYyNyVBvOIKl/mn6qLTMHu2OPmIpZi7kWV2Q2lCV
	 cT1yn7vil9me9va9G23yJ+lk/JcT5LXOyIC7d0AgsC1uu2QzmRq10pODyUyyd+HeB4
	 ApksjBRFI9IqKEEoK6hCuckyZVPpOC2eI+asujfCh+G85Yu18eywmnP8wJiWi705hv
	 ga1FFyGl6rHahwKngQ1m0ugQ71Cx40azuv+ia1VgRsCS16YoTR2X6p0Ml7Ire+QCbk
	 x6TLB/NpFJukDe+838T8gfzFaIUCCf/p4Cr08WuMKtEL0u4tW2pvySUe4ganlXRYc/
	 Q0lvyVM5jnvkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B586760F28;
	Thu, 17 Dec 2026 12:28:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 58924E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4ACC740B9B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yXQUd88-eMI3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7242640B83
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=sgOuRzPb
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7242640B83
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:20 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso495777f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510499; x=1798115299;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UqqWYeEeGNmBLNPX7UANWpHxb/BwEESJDY7tATjmZ+s=;
 b=sgOuRzPbMJ1p4HKVxoAHq/Xy/YeoyBMnVTJTRg/rL1GBQsMyyKA5gUafHqg4f7pxxZ
 +P2XHW7pFRAUFhza5K6QE3uM8gXkA8d8gsmpkQeu2Yjkz4wdJZY9FTHItu/jGTJgTqrN
 J2VuFkvCnVt6OJbLnyMboio/Q3nhwaapmSYpNwVXLnsjJnk9ymMiXjlEGyACQ2yRqes+
 wX6vVOsh+1vmBfFPC/oH43F+pPKYlIEs9CjyPB+KUKb2qlbjDAaAqopbUAjCSMuu46hs
 e7I0QBT9oias6teJqudVFfPOle85ZKITPDw1bWLFxbU+5xA7wuKOrgREGJDijBQ1OVw5
 R2pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510499; x=1798115299;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UqqWYeEeGNmBLNPX7UANWpHxb/BwEESJDY7tATjmZ+s=;
 b=YmCtr+tWZ5sNCh4cvugVVd99U1HroF8hLb/oIocCvI3OUqR0NVstFkxeTgXUeTdo1V
 /3vSYlmoE/VpyHaiXnM4xdC2lFtxVCYjK5hnA9vvpOvdZBScaSR9Ipa6Hak/fKQBWQng
 dp2rs3j9WFXF/B/tpGKyD1Yigrn1TuqvnoI4O5rHb06BF1gCaRUhrn5Sbnxvxe+Dc2+w
 9F4YUBsKB+4QYId/So4AeSl5mg7YJRshde3UrcllHjyZmncBgsdeLZBFy+FPdFvsJJU4
 zi2Z/mY6873SrpbhibFlQ+TuLs4RqEVDYmml+93/mu5HOKGHU4Bc3FZavMzPjwxeBgiW
 RLIg==
X-Forwarded-Encrypted: i=1;
 AL+hErECp7K+/uBbRtzQIA2cY0CNBHEIuzea0j+eyVfJChcnr8pQOu7kvTMK4pLKP5B0pfPo1Zw6ZIA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFskoGTsdMxa7huNFvAP+HZknealsSfniqZd+DNJjjDTpd/iNKS
 65Gyc4kBWMR17Ah3f+bd5ubRPoZiVJhVEqEga2keI+vq+i/ePnwi8acQFIacxSM995c=
X-Gm-Gg: AZFdTZf8kDr9XF/aUXET7JZ1NqDlLVphdUwludxzHXjRMXYz/s9e3S9cWzhzwCw6Zev
 zPHXTm5TEnb7xigwLjwQMrOR2I9CEc5ENCnvretv5+Rw8dr5VWAhzLgfzldfp13vl4UGznUF6gz
 TWWaar4sugDLJSEj4qCA9cCD/ZXVXa2ht3eFYOGOAoxM+0rcSntb2mD5JgDK/g46bg6CipnWQtg
 zM5ZIy4vcRLLKNWtcX4MQkdL1D80aomOOJG2vdidhpV2bl3HbUOyl57pT0Lbrn+tINXAn3bES+m
 r067t0YLZV5R37k5d+zRIiq1nF24IsM24aYuGQcLHtJWzaZfq6yXzv/QehL3s5MqOorJKPAekN6
 snvPfPeeDlQDzKP9i0hGXN40grO2utjEuzhpJtL/m6Swu4Jzz+5WKVx8pBmcbz0Bl7P3R7Qr3LW
 UI0RBiQLR//0A+V91SARTGcZBGcTDwzxVPyr+lf/iXqxqssrAdx/r/dJtxTuNvJ/dvWwgRq8WMN
 7wKvHO2bfrLCQE8mOWZzGhgs6sllaycAHAPj5URXJN2JnaF2rvsrlXyJ9f2oGvDQ1a648Zas3vv
 /9Vawwy5KHLfI7BNHwuacU0IH/NHqLHaIhIDdlAnvo4H8FJCr+mOtA5si0fOAJ8KMNX8GKLBsiD
 37upPPeQxUStRIeTMPNTtnPYGD+v5UoPMEz26VOHC2X/s+bejom5TaKWSMFzUoyRuJ38kEfkZG8
 PEyKWkY1A311bfrl/lcZP0WCsq5xhBt0HcjXKTGMul6/JTvgd0dBiNGUjZK7Xzb5rk1lPBuad24
 KF7+6x+Lbmb8wcshd2nwVYT45TNFx+8c0TlrTm3+PDtevq/XzyTVmrNOYMaFzrZ+9W2Kzyqf3eC
 nTkSo2XBfeWJV8FYDH1bt6vN4nl3KLQU2+0JuhpYMNvO35Zp0raWwA0Y+9GjRtc3qPvCW3kOKj9
 hX4bC8mIXjD3cbEwRxwvP99cTljWjXwLobD0ZUsyy5/4OJ6uR1sRlLtAdOFqVnmzsYPdnFrEecx
 OF9Po2MiFnNU16SZGoBDR9S5cvIcj3FFE=
X-Received: by 2002:a5d:64c9:0:b0:48d:f99d:a0d2 with SMTP id
 ffacd0b85a97d-4ec1e6125acmr3023141f8f.15.1797510499138; 
 Thu, 17 Dec 2026 04:28:19 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:18 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Ana Bobillo <anabobillo3@gmail.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH v4 05/15] efi_loader: require a power of two PE file alignment
Date: Thu, 17 Dec 2026 14:27:00 +0200
Message-ID: <20261217122750.2860410-6-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
References: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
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

efi_image_parse() pads the raw data of each section to FileAlignment
before hashing it, to (size + align - 1) & ~(align - 1). This only
works if align is a power of two and !0. Add a check about it.

Fixes: 4540dabdcaca ("efi_loader: image_loader: support image authentication")
Co-developed-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/efi_loader/efi_image_loader.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index ea38a9b07c21..7b847aca866d 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -19,6 +19,7 @@
 #include <crypto/mscode.h>
 #include <crypto/pkcs7_parser.h>
 #include <linux/err.h>
+#include <linux/log2.h>
 
 const efi_guid_t efi_global_variable_guid = EFI_GLOBAL_VARIABLE_GUID;
 const efi_guid_t efi_guid_device_path = EFI_DEVICE_PATH_PROTOCOL_GUID;
@@ -511,6 +512,12 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 		return false;
 	}
 
+	/* PECOFF requires the file alignment to be a power of two */
+	if (!is_power_of_2(align)) {
+		EFI_PRINT("Invalid file alignment %u\n", align);
+		return false;
+	}
+
 	/*
 	 * Count maximum number of regions to be digested: three for the
 	 * header, one for each section and one for extra data.
-- 
2.53.0

