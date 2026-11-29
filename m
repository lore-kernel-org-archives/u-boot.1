Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EB0606A325
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 22:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OySem+Jq;
	dkim=pass (2048-bit key) header.d=lex.la header.i=@lex.la header.a=rsa-sha256 header.s=google header.b=FZMvCDnn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01619605FF;
	Sun, 29 Nov 2026 22:15:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xCmiSEEQ4ei5; Sun, 29 Nov 2026 22:15:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E504160665
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795990533;
	b=Kvsrm1uWGj0PDLNvBXM4JK9rcvZWF88ZM0lVsAFXXVDWWxXuKzCaaFuc3KOdEowhJfUH
	 NydJwEpQT8VPV/UWaNbueixrJDwtJbeo2/BW2h3qUVhUJrIFxgE8q0E2WtvD6XOaL3O5q
	 wlj0C8Z+YAw2iHCbv46e8FmIxr0ECw26RFGM5kVT5TUkDUGoenX263WhTPTsKNNIOfy8+
	 c2jycdxIvJvrZSQKnzH7IVshybnN6gKa/gCusYSIyqExua5mBNlqbNwmuUrDzRc0GcUjk
	 MCp9zqRUeZp3SjVVp2y060Q0KHySyMyTzHT3c7SrrbY077C77GDt75ODJsoOIyYT8gA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795990533;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YVKuVy5NR/C+0+AQJePZdKDB75D5DU9n6DJXe9Ox5Eg=;
	b=cuesFcSQquNLsLpLFKk5hmJ5BMZbx8vdZSa5BJ3epqZlNMlIEESxJ1K9EDPPjEvwbYik
	 bU5tJWYWjP+Kdn//487lYmBsDAPKhdmFWwL5HYheCRHj3AOvU/J19jGtnP0rAdC7JBfi7
	 lUwd4vkAGoFt/WHcWBHAWexlfvzRI/sdj+wRWGCWk+ueQ6Qs8xLW49zS6bzFpBmlaCpLE
	 jjpE9os0bdzUb8pAe+dWTNkiYFB55PnYophdWdckNK5R2Jv/Bov58Ezh1h/8H1chRDrCo
	 K0wn7Wbe25BvkuOnoZ2n9d6c/KgjVYoeK97FmAvWENeDzM8+SmsGdk8kHZIC8KqpCgQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=lex.la;
	dkim=pass header.d=lex.la header.i=@lex.la header.a=rsa-sha256 header.s=google header.b=FZMvCDnn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795990533;
	bh=YVKuVy5NR/C+0+AQJePZdKDB75D5DU9n6DJXe9Ox5Eg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OySem+Jq6qnayLsCwzU4NJAj5zBWJ+5LfCV0dGnFCHfHa+kpa0OjHpGAbBX2qpclG
	 y1vq2CWmj6fQ/kq7Iq6fifmdb36akxlTtWBvK4i2XzUaaE6fGFbXi+liaOJTArRDnL
	 Vvqp3h3YrZ8/0Asf5YSfY//dAt21IYh2/6BlKZLhDdNF+QkSL+v/dJZGVsRPsYgH/N
	 1Jco2dkK6O0Ff8AzajVIuub3bGr93OgvyLzpRBCpJT0QqQsos70zDxxEj9m+jWKFAp
	 p7w4S5UHFHGcHRvJ84AmiL9pr64IDvPbXeFSoJAIBIORGDqzv39tSAwaV9Je5Lf25e
	 YrSRH8ay7BIAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E504160665;
	Sun, 29 Nov 2026 22:15:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A952C43
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9B9AA60608
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZbcvlB2YIat7 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 22:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A862F60604
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::535"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com;
 envelope-from=f@lex.la; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=lex.la
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=lex.la header.i=@lex.la header.a=rsa-sha256
 header.s=google header.b=FZMvCDnn
Received: from mail-ed1-x535.google.com (mail-ed1-x535.google.com
 [IPv6:2a00:1450:4864:20::535])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A862F60604
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 22:15:28 +0000 (UTC)
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6ba380cd8dbso13172877a12.3
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 14:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=lex.la; s=google; t=1795990526; x=1796595326; darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YVKuVy5NR/C+0+AQJePZdKDB75D5DU9n6DJXe9Ox5Eg=;
 b=FZMvCDnn1Q84DJ2i2JSg+rHXpwcm1De2kjNkVYSj90iLGgiZ7yLt/x4FhVcqzD6jt4
 +LmcDxrz2/O5c4TJEbDOMnCHjsYAb1In8XlqNOA6KB+ngknMWPZet3BQo5qJ6BBRzP6x
 rXYJKFBfv0Pqfqeb5V0+8mlG/6VLP7e3/vIIDOaxIaqhow6JXfYjDuiOenhkfiYZlYuc
 NuIOj4oms+afPljj78arhAym0gn01PP5O78IiGNm71MQ8La9tFiGGAjilS72lPIarIe6
 s0MlxM79dx14XcKefrTHioViWxLRES0SxzOTF7RsoSCAFMhPVTE9nvEUAJI8x+3w/+5g
 3mug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795990526; x=1796595326;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YVKuVy5NR/C+0+AQJePZdKDB75D5DU9n6DJXe9Ox5Eg=;
 b=mLEz1qYQSrK9VDLgt7y0G9bfk+CI0z4/Np2u5MJ0PhO5XyWVfi/8SAiNa+bsbUg3wM
 e1D1DHB221gSsHhWftgthVcB2E533buLSVjFrNtfqeXiHPV94dxJ+qQW4wFAQA5GZt2q
 o1JL7hqGRnubyYSLB0ylj7bUtivWGBiYMt+J1MesXD2tXFRiOcN8FC7VW2ZS6eRwIUqU
 YOUUrH/ydxfluH9hUYnt2i+OGZJlyEAG0sLEjAzdWZ7LMS3r+7e5VK+kUE3uZtIo8dy8
 B/CZIimsa3MSFjQ7AdKFHlW3bJwMEmWVxqv+G5yeh1vejSAqGy+Pq7nrMif0FI8xrOxw
 SEfg==
X-Gm-Message-State: APuU4Z/ZKHYVquKA9n1tcxR0zVCJ5iOncc6YkJJRMobAH4teCSU/NtQ0
 UkyvbqMJeVzzNr8ga+erv8/GL3ao2eH/prCYPc642A7OVb5rmjEjtfn3pS4pn9QrfmqDorJgtfU
 3NoJyLZLQ/w==
X-Gm-Gg: AZFdTZf8AauGUI1hFzfIHOnpNKggDjcPLkHlCd3YGlnt63foghMihqG1PXGbS8TbI2K
 DDD4NMYR9dT6G70AZ/EkekN0KnsBsNljeCpXsnb8AO26u93VYDTIWlRY4lMzg/h49xYd2Ctd4NS
 uMtCk5Qr4onsGTlx46iuOCSBhr2oR7JsRJZkUBaBaAlgXQkvF3hTyPP7J99sCRTf0z57l+V892m
 X4Kn1p/ZbcLDsleRrT2V4zKrfeCXu2Z0KVSiC35Gh9aXO3n5c348mT55LOA857gJqposMrwvIbl
 xiRhSZpa0KBONbggwnGd7pVxB6GfiQ6akUO/TDoN3gveO27/yFcx+dXL4FroLQ21KSmMNkCuAZD
 hsGAlYPG89sYIz4H5yJoeQSv9SsfuVtMo0JtYkwCUAOTpo5LGqqL1XooEn0v0pMlDArC+Q+xI7d
 rLDdB/Crv7ZyKPgqr4EoLXjPRhAb0BynF3SRS/GBPWryEntcSGTYOzao/uZi1uNVUOAPGx6h4o6
 1KQznqzqvYNOW/4KiB1hA8vdLhGwGhaqQaMaK8G2N+cySwUzmW2BfCCN5W7x0XS071N7eP54oZ9
 KKlqhfC9
X-Received: by 2002:a05:6402:1ecf:b0:6ba:92c4:2314 with SMTP id
 4fb4d7f45d1cf-6ba92c42493mr17064315a12.11.1795990525985; 
 Sun, 29 Nov 2026 14:15:25 -0800 (PST)
Received: from remote-01 ([84.17.55.134]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba370e77d8sm13175283a12.14.2026.11.29.14.15.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 14:15:25 -0800 (PST)
From: Aleksei Sviridkin <f@lex.la>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Tommy Shih <tommy.shih@airoha.com>,
 Kevin-KW Huang <kevin-kw.huang@airoha.com>,
 Lucien Jheng <lucienzx159@gmail.com>, Daniel Golle <daniel@makrotopia.org>
Subject: [PATCH 1/3] net: phy: add phy_interface_by_name()
Date: Mon, 30 Nov 2026 01:15:17 +0300
Message-ID: <20261129221519.80487-2-f@lex.la>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129221519.80487-1-f@lex.la>
References: <20261129221519.80487-1-f@lex.la>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ofnode_read_phy_mode() maps a phy-mode name to a phy_interface_t
inline, and adin and the SoCFPGA XGMAC open-code the same loop. A
command that takes the interface from its arguments has no node to
read, so move the lookup into a helper and use it from
ofnode_read_phy_mode().

An unknown name returns PHY_INTERFACE_MODE_MAX, since the empty string
is the name of PHY_INTERFACE_MODE_NA.

Assisted-by: LLM
Signed-off-by: Aleksei Sviridkin <f@lex.la>
---
 drivers/core/ofnode.c   |  8 ++++----
 include/phy_interface.h | 17 +++++++++++++++++
 2 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/drivers/core/ofnode.c b/drivers/core/ofnode.c
index 29d2041086..3859a24a07 100644
--- a/drivers/core/ofnode.c
+++ b/drivers/core/ofnode.c
@@ -2087,8 +2087,8 @@ ofnode ofnode_get_phy_node(ofnode node)
 
 phy_interface_t ofnode_read_phy_mode(ofnode node)
 {
+	phy_interface_t interface;
 	const char *mode;
-	int i;
 
 	assert(ofnode_valid(node));
 
@@ -2099,9 +2099,9 @@ phy_interface_t ofnode_read_phy_mode(ofnode node)
 	if (!mode)
 		return PHY_INTERFACE_MODE_NA;
 
-	for (i = 0; i < PHY_INTERFACE_MODE_MAX; i++)
-		if (!strcmp(mode, phy_interface_strings[i]))
-			return i;
+	interface = phy_interface_by_name(mode);
+	if (interface != PHY_INTERFACE_MODE_MAX)
+		return interface;
 
 	dm_warn("%s: Invalid PHY interface '%s'\n", __func__, mode);
 
diff --git a/include/phy_interface.h b/include/phy_interface.h
index b74f4ccd84..40177e3b33 100644
--- a/include/phy_interface.h
+++ b/include/phy_interface.h
@@ -124,6 +124,23 @@ static inline const char *phy_string_for_interface(phy_interface_t i)
 	return phy_interface_strings[i];
 }
 
+/**
+ * phy_interface_by_name() - look up an interface by its phy-mode name
+ *
+ * @name: name as used by the "phy-mode" device tree property
+ * Return: the interface, or PHY_INTERFACE_MODE_MAX if @name is unknown
+ */
+static inline phy_interface_t phy_interface_by_name(const char *name)
+{
+	int i;
+
+	for (i = 0; i < PHY_INTERFACE_MODE_MAX; i++)
+		if (!strcmp(name, phy_interface_strings[i]))
+			return i;
+
+	return PHY_INTERFACE_MODE_MAX;
+}
+
 static inline bool is_backplane_mode(const char *phyconn)
 {
 	int i;
-- 
2.53.0

