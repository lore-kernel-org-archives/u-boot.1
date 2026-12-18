Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB728606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 15:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NIpKOrM6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A698440C00;
	Fri, 18 Dec 2026 15:44:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KB9E8Mwau0VB; Fri, 18 Dec 2026 15:44:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D2AF440BA0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797608658;
	b=pjLgnxzPPcVL2QCzc00ns1JcI6krmn6+tGiQkFcJPpgrnBRHvOhk+qgHgSwASnm4YQ7L
	 7bHXpGCzGuD5glzMce7oc3aNQjMkBgYTsdUigJMIY5g8O3gekys5luRGIU6dVcPIk8o9n
	 euKEtov4KogmcyZEFh6OzudQa9Wq8p+KzowsbicfNIPimCoVQt0IbeI5HlRoG2krLQHWa
	 A8bxrjWtYtxQOFO0a0uha8jVKSFSKwTHNOG0zoQGxuc5royfB4+Hf44j4Gf32CyPP647z
	 GncNm56u5/2r8PyQIzUkbYxsUmTAH3MSnXW4SHDvmupKRV9JgwMqDKod8JX1mQq+g/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608658;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rbWdtT5uV3jYFVYZIDl3LEj0Wi0IFJvMcjtwjN+jNfY=;
	b=EWbeRdYGGw38AnXH90kiojIPoCSOHGKKGH1iMa1YEuIKr2ZDheuyqyWTZQXUUkQvE/Q1
	 Q/IpfNFMBk5pmTumEuzRORF+4GXSUBZZvshzdm3UkoccYTHoIGK/ZTp1kVTRUsLE2Eh3U
	 3VTw7BPRK5vhQypCQ5jJ25CPHzGGy7aYlryX6VznYdr5qwrADFNBUhQFHZrTkepLGVgQE
	 UgqMb8wnhxQ4lF9r4UsfkBhaiuq4i6onUOM0+kaGAzhOX7f4YC3i51nbW0Wfcaez6BgGL
	 x83nkCyA8VJn0oUFzuqCYv00u5VAAGgG7WFpA/hLvXFNp6RwimNll0dMWXRRZScJH3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797608657;
	bh=rbWdtT5uV3jYFVYZIDl3LEj0Wi0IFJvMcjtwjN+jNfY=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NIpKOrM6GBoeBF374kd7Mu/X99Px+laBqCo16LVG/vMmphN8q2JV15vrk0QqE1ZaO
	 AakMSSlzYCzpte/V+6cWQB7VeGV0LDRu83GKFUcn1dxB0FTVdIJe/rP91U9bYqU1q7
	 GDdnpuYP1RVOtRF5briyV9OE6ubPGGbhSTu4KripOTnrwyhmFjAEAGivhWVyDYITYE
	 +iWx/XWr8xfgDNPBu3Oqqi5NIc3p896rAleuTYBuBzbteN2/XYQCmqrHWq2l8W761r
	 kcojNLYjIY6mbGxL8kJ6D3JY+nCyvKyQ9QyvxeA6dDyxtlsO8O/Ji+GvBk60IwDlnM
	 IMePpLIDvXKyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D2AF440BA0;
	Fri, 18 Dec 2026 15:44:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C24F169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F3F5E608B9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I3YDJChZgtz8 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:44:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 30F0660A6F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 30F0660A6F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:16 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xeYPq-000000003dx-3OLW;
 Fri, 18 Dec 2026 15:44:13 +0000
Date: Fri, 18 Dec 2026 15:44:10 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Tom Rini <trini@konsulko.com>, David Lechner <dlechner@baylibre.com>,
 Daniel Golle <daniel@makrotopia.org>, Carlo Caione <ccaione@baylibre.com>,
 Jonas Karlman <jonas@kwiboo.se>, Michal Simek <michal.simek@amd.com>,
 =?iso-8859-1?Q?Rapha=EBl?= Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Peng Fan <peng.fan@nxp.com>, Padmarao Begari <padmarao.begari@amd.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 2/4] test: dm: ofnode: check that a disposed tree frees its
 entry
Message-ID: <31c42b190c24affd02af709c52dfa8da3902c842.1797604151.git.daniel@makrotopia.org>
References: <cover.1797604151.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797604151.git.daniel@makrotopia.org>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register and dispose of twice as many flat trees as the registry holds.
Check that a node stays valid while the entry of another tree is reused,
that a tree obtained twice survives the first oftree_dispose(), and that
the control FDT is left alone.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 test/dm/ofnode.c | 59 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/test/dm/ofnode.c b/test/dm/ofnode.c
index 4fb9bf8ce6e..4a31d16a87d 100644
--- a/test/dm/ofnode.c
+++ b/test/dm/ofnode.c
@@ -1447,6 +1447,65 @@ static int dm_test_ofnode_too_many(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_ofnode_too_many, UTF_SCAN_FDT);
 
+/* check that disposing of a flat tree releases its place in the registry */
+static int dm_test_ofnode_dispose(struct unit_test_state *uts)
+{
+	const int max_trees = CONFIG_IS_ENABLED(OFNODE_MULTI_TREE,
+					(CONFIG_OFNODE_MULTI_TREE_MAX), (1));
+	const int num_trees = 2 * max_trees;
+	const int fdt_size = 256;
+	char fdt[num_trees][fdt_size];
+	oftree tree, other, again;
+	ofnode node;
+	u32 id;
+	int i;
+
+	/* Only flat trees are registered; two are needed next to the control FDT */
+	if (of_live_active() || max_trees < 3)
+		return -EAGAIN;
+
+	for (i = 0; i < num_trees; i++) {
+		ut_assertok(make_ofnode_fdt(uts, fdt[i], fdt_size, i));
+		tree = oftree_from_fdt(fdt[i]);
+		ut_assert(oftree_valid(tree));
+		oftree_dispose(tree);
+	}
+
+	/* A node stays valid when the place of another tree is reused */
+	tree = oftree_from_fdt(fdt[0]);
+	other = oftree_from_fdt(fdt[1]);
+	ut_assert(oftree_valid(tree));
+	ut_assert(oftree_valid(other));
+	node = oftree_root(other);
+	oftree_dispose(tree);
+	tree = oftree_from_fdt(fdt[2]);
+	ut_assert(oftree_valid(tree));
+	ut_assertok(ofnode_read_u32(node, "id", &id));
+	ut_asserteq(1, id);
+	ut_assertok(ofnode_read_u32(oftree_root(tree), "id", &id));
+	ut_asserteq(2, id);
+	oftree_dispose(tree);
+
+	/* A tree obtained twice stays until it has been disposed of twice */
+	again = oftree_from_fdt(fdt[1]);
+	ut_assert(oftree_valid(again));
+	oftree_dispose(other);
+	ut_assertok(ofnode_read_u32(node, "id", &id));
+	ut_asserteq(1, id);
+	oftree_dispose(again);
+	for (i = 0; i < max_trees - 1; i++) {
+		tree = oftree_from_fdt(fdt[2 + i]);
+		ut_assert(oftree_valid(tree));
+	}
+
+	/* The control FDT is never released */
+	oftree_dispose(oftree_default());
+	ut_assert(ofnode_device_is_compatible(ofnode_path("/"), "sandbox"));
+
+	return 0;
+}
+DM_TEST(dm_test_ofnode_dispose, UTF_SCAN_FDT);
+
 static int check_copy_props(struct unit_test_state *uts, ofnode dst, ofnode src)
 {
 	u32 reg[2], val;
-- 
2.56.1
