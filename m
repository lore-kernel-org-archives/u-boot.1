Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AF7606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 17:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b2EdIV5G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkiyjiK5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8BE894057D;
	Tue, 15 Dec 2026 17:16:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ahSPSvi6cQ7I; Tue, 15 Dec 2026 17:16:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C964240580
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797354988;
	b=l/TCTRxTGPXkrrwzrkYOlSqGQoh60iIfejG+KkKp9JleuNYa1e/HezqtpnMlW5fXKUo9
	 /npr7I14bu4ZB4UhlXect6EN2tFe9emUEHjhPQ+G2xE8LpFBQHOl2piJFOXnx73qnhxfE
	 VdN/wP+rDWImTH0kY68Irxv+fIYmISJtTu8p1QfxcKLePZ/xfU4gZGV1TC58devrSrpOt
	 poVgHbEIIXKk7xS9+VD7z+rk788+vGhhABKaab4fTSit3nkI7u9qpiL6xIgozIeJ8Dla4
	 6u92jTLF3HsR+SGav6pJ5YbP6qw+lTVo7arDQxNKgg8yoEROFlMyymuL7qmV24RLQVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797354988;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aY34dgvxO8uYWUMePhrjyEJiUq7C7Ugquej9aQGPMgY=;
	b=blhXO6i9w3b8eki3WCrlyr8q4FENKahZuNQRSJuaPF2+OnW42xH/thuWqKpojFDilpW3
	 smsOXqZyRUe234cAE4Xeuw4eOr57E9RN6hYGNN8vDaZJy9QhOvEHdP1guXAJcQkqB31As
	 uk/MZbdpZfqancLuqzVR7xnZGqxKaB7z93xc5OOzSrXKco55J3exBPo/z0MewFPBdz3kr
	 ZUWpyPpwBh2U1BDoMa/EQkEPu6euIntsHSSEGhKj4md8pgmTFHgNE/rJiZS5LSWBzefTY
	 7W9k17RMNR+aoQTTqkhuCzgGzWfHaxuhrRYcnr7G+7/iMQ6mLogbxK+b7NWDP0sPQCQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AkiyjiK5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797354987;
	bh=aY34dgvxO8uYWUMePhrjyEJiUq7C7Ugquej9aQGPMgY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b2EdIV5GobrirSE4h9bTVJrMA3lQ8w4C6h8uwQ4yRssXirKXCHpORrJrHlpoMUVYu
	 Dh/ICPxsSBeT4UN3ShHS4xQ52G5mPpnpWn9nRkdrhK4AtlMETWfIyYLXfYFOgiN7L4
	 4m0al1ybX9pxQOmfQ3YYoEsTFidnC4yA5FzToxuzR3a9jWrrJqvddLCTD9KnvjNEJ3
	 lPP/AlB0AXBM4cHH+1VLGspFItQm65BNzzg9qnu/hz7K7MLwMb+98PoLGjgPjglOMi
	 y3flzSrd4ppGdyFt35H/BPVFII/qCvepLVZc+ywblHL+j4+CwtgQGGP5Ib9FWRd1RZ
	 UWSszyQ+uaZsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C964240580;
	Tue, 15 Dec 2026 17:16:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B1C2F364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 970D540580
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2QfF5ZCcLpnU for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 17:16:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B8B5C4057D
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=conor@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=AkiyjiK5
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B8B5C4057D
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1E1D7448EE;
 Tue, 15 Dec 2026 17:16:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590551F00936;
 Tue, 15 Dec 2026 17:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354984;
 bh=aY34dgvxO8uYWUMePhrjyEJiUq7C7Ugquej9aQGPMgY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=AkiyjiK5HF8lilSlsL1E0Az11kra83dXZfII9mu1W3atXggNDVA3Sk9RZEQlfCgYv
 B1eumi/kHP4Rvx+ejb5AwrNvKD/0tkfEWCMOWsILRizM7A6ONFFsVz4QycwQytqzqO
 XQ67csE3xs5HXEcnrdi8qtjSNRKmtisO8z+3+fGCb1TYfTZm8cd3G8o0zqcF+Mw/6V
 WiHhjChqffUZLuShoOW1p59N57QL5GOVh+QqFLoKM/s7IiwemE+dKmS8+nD1n4TpOt
 5EokpwVOGzbZSYFy/t5YFQSvnGcu/qW21vYz8JRn0IM+rbbQzF2OAHfH/xbdoU1crz
 4aPJ+xtjM5lVw==
From: Conor Dooley <conor@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: conor@kernel.org, Conor Dooley <conor.dooley@microchip.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>
Subject: [PATCH v1 1/5] pinctrl: generic: support non-string pins properties
Date: Tue, 15 Dec 2026 17:16:01 +0000
Message-ID: <20261215171608.2884526-2-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215171608.2884526-1-conor@kernel.org>
References: <20261215171608.2884526-1-conor@kernel.org>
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conor Dooley <conor.dooley@microchip.com>

The pins property is permitted to either be a uint32-array or a
string-array, but U-Boot's generic pinctrl code only supports the
latter. Add PST_PIN_ID to pinmux_subnode_type and the corresponding
code to permit using pinctrl_generic_set_state() in drivers that support
hardware using the uint32-array form of the property.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/pinctrl-generic.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-generic.c b/drivers/pinctrl/pinctrl-generic.c
index 81a9327eb35..e6aea18b753 100644
--- a/drivers/pinctrl/pinctrl-generic.c
+++ b/drivers/pinctrl/pinctrl-generic.c
@@ -231,6 +231,7 @@ enum pinmux_subnode_type {
 	PST_PIN,
 	PST_GROUP,
 	PST_PINMUX,
+	PST_PIN_ID,
 };
 
 static const char *alloc_name_with_prefix(const char *name, const char *prefix)
@@ -349,9 +350,16 @@ static enum pinmux_subnode_type pinctrl_generic_get_subnode_type(struct udevice
 	if (!propname)
 		return -ENOMEM;
 	*count = dev_read_string_count(config, propname);
-	free_name_with_prefix(propname, prefix);
-	if (*count >= 0)
+	if (*count >= 0) {
+		free_name_with_prefix(propname, prefix);
 		return PST_PIN;
+	}
+	*count = dev_read_size(config, propname);
+	free_name_with_prefix(propname, prefix);
+	if (*count >= 0 && !(*count % sizeof(u32))) {
+		*count /= sizeof(u32);
+		return PST_PIN_ID;
+	}
 
 	propname = alloc_name_with_prefix("groups", prefix);
 	if (!propname)
@@ -422,6 +430,15 @@ static int pinctrl_generic_set_state_subnode(struct udevice *dev,
 				return ret;
 			selector = pinctrl_pin_name_to_selector(dev, name);
 			break;
+		case PST_PIN_ID:
+			propname = alloc_name_with_prefix("pins", prefix);
+			if (!propname)
+				return -ENOMEM;
+			ret = dev_read_u32_index(config, propname, i, &selector);
+			free_name_with_prefix(propname, prefix);
+			if (ret)
+				return ret;
+			break;
 		case PST_GROUP:
 			propname = alloc_name_with_prefix("groups", prefix);
 			if (!propname)
-- 
2.53.0

