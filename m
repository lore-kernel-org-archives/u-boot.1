Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5BC606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 15:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I0J1DjSt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92EDE606F1;
	Fri, 18 Dec 2026 15:44:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Do6AUvfOXNR5; Fri, 18 Dec 2026 15:44:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C01A060833
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797608652;
	b=DDRLdar84SJCPJmx1aOiO/rXozkqDhdiNtujdA+Iq9NeVQwCktkET3KR42dKeJ+ShzNl
	 LwepNz8HI/04O6K4zTBYhmOWMsQC0QRBRTLnIoHa2Vy1akrZ8ycBoijUYl1qbybH5fOsh
	 /75zCIb3FRUqLBEi5ALJ+hKIHRyoDnqnKfp109gs5sujoNZZK/JcK8T3aqlSBbo0+Hh0M
	 g1jj98qcxCDuGG6NplDdAy7L3bNr/OkHW1mkQqyFkzGthTqw/go2y1RzXtCjdE5z2QiVI
	 MkWWJqWZ63Hq/JR3BYFPFk0y6gQ1tHTSqM9WBVB+pslZ92GobecWs0s/VAEuCCKb7Ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608652;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WrVxOVsnO4Do5OFKMtOHsHLBeaxjEdeW1MCuTbCBEpI=;
	b=NS0R0qYcV6TfMwWTavn261qf4GmW3Ysd0LNppy7Q2tWKFlbjott96aOhDZNhT6D8SRSF
	 f/sqVCr+SS9YP+g4uzdG688BBDvfXktCzY35qD+zn45BQ6uqKXxoPfWOD6KzTeyYUISIZ
	 49bXZAk2cr4YaiHwep/aXk+/Y6A8F8ZxP0OqU5+SQ81aQPyxxWRUQrYHWAnChwcfiaJ2c
	 KVnspSa1fafXdJNOy1f6hAnvRrl8vyq+KNSexfvvKpIhA1V8LoCPCJTZxkHrfRz86GeRr
	 GyZU3EHP0y6Aj2/cD90PkusecVzmQwA6pLwKtYJNpS1As5wEI2Fewja2fxly3WmzHLg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797608652;
	bh=WrVxOVsnO4Do5OFKMtOHsHLBeaxjEdeW1MCuTbCBEpI=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I0J1DjStyBtz82/Fy1UWqybwWH9Zl+/yL8PzM533iLr6gySS2d6TyUeV69TixVYJv
	 8MTJCV8t2YPEhxBcvFwPTcDArDZ0pcPiafFt/yqx4W/EBpbfMKdmjBewyWwPEOGReZ
	 4mn4TCfKAW4yWXkY6ahlCL92WTLNeGOZROYI0bY4HHInXE6MMm2jsLE4igLcZMZEq+
	 jnxbvmW3TclItsMfWbJtv4xiA5HBrMHK6sx/1IEStykTe/R7zU4QWgsFB7xVT2UKq5
	 bj24ArSrrOO81yowrpmu/BMMA5XPVCHqCgF0eDlLLnvQi6IhFQAGZz+UDwyGfACT+n
	 wV24Z7NwkeibA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C01A060833;
	Fri, 18 Dec 2026 15:44:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E677763
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 831CB402CB
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FDj_TsYKZg34 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:44:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A67B040128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A67B040128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:10 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xeYPk-000000003df-1OWB;
 Fri, 18 Dec 2026 15:44:06 +0000
Date: Fri, 18 Dec 2026 15:44:04 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Tom Rini <trini@konsulko.com>, David Lechner <dlechner@baylibre.com>,
 Daniel Golle <daniel@makrotopia.org>, Carlo Caione <ccaione@baylibre.com>,
 Jonas Karlman <jonas@kwiboo.se>, Michal Simek <michal.simek@amd.com>,
 =?iso-8859-1?Q?Rapha=EBl?= Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Peng Fan <peng.fan@nxp.com>, Padmarao Begari <padmarao.begari@amd.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 1/4] dm: core: ofnode: release a flat tree in oftree_dispose()
Message-ID: <7fa8049c8ae32a3fe2e0e759e8c2d4ffbf1d35af.1797604151.git.daniel@makrotopia.org>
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

With OFNODE_MULTI_TREE every flat tree passed to oftree_from_fdt() takes
one of the CONFIG_OFNODE_MULTI_TREE_MAX entries of oftree_list[], and
the entry stays until oftree_reset(). Each boot registers the devicetree
and the FIT at their current addresses, so a board which retries a boot
in one session, as "bootflow scan -b" does, runs out of entries and the
device tree fixups fail or are skipped.

Count the users of an entry and clear it in oftree_dispose() when the
last one is gone. A cleared entry is reused for the next tree. An ofnode
carries the index of its tree, so the entries of trees still in use
stay where they are. The control FDT is never released.

Provide oftree_dispose() without OFNODE_MULTI_TREE as well, so that
callers need no ifdef.

Fixes: 92291652b574 ("dm: core: Add the ofnode multi-tree implementation")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 drivers/core/ofnode.c | 58 +++++++++++++++++++++++++++++++++++--------
 include/dm/ofnode.h   |  4 +++
 2 files changed, 52 insertions(+), 10 deletions(-)

diff --git a/drivers/core/ofnode.c b/drivers/core/ofnode.c
index 29d2041086a..b5ac71281e3 100644
--- a/drivers/core/ofnode.c
+++ b/drivers/core/ofnode.c
@@ -25,6 +25,7 @@ DECLARE_GLOBAL_DATA_PTR;
 
 #if CONFIG_IS_ENABLED(OFNODE_MULTI_TREE)
 static void *oftree_list[CONFIG_OFNODE_MULTI_TREE_MAX];
+static int oftree_refs[CONFIG_OFNODE_MULTI_TREE_MAX];
 static int oftree_count;
 
 void oftree_reset(void)
@@ -39,6 +40,9 @@ static int oftree_find(const void *fdt)
 {
 	int i;
 
+	if (!fdt)
+		return -1;
+
 	for (i = 0; i < oftree_count; i++) {
 		if (fdt == oftree_list[i])
 			return i;
@@ -47,15 +51,31 @@ static int oftree_find(const void *fdt)
 	return -1;
 }
 
-static int check_tree_count(void)
+/* An ofnode holds the index of its tree, so a tree in use keeps its slot */
+static int oftree_find_free(void)
 {
+	int i;
+
+	for (i = 0; i < oftree_count; i++) {
+		if (!oftree_list[i])
+			return i;
+	}
+
 	if (oftree_count == CONFIG_OFNODE_MULTI_TREE_MAX) {
 		log_warning("Too many registered device trees (max %d)\n",
 			    CONFIG_OFNODE_MULTI_TREE_MAX);
 		return -E2BIG;
 	}
 
-	return 0;
+	return oftree_count;
+}
+
+static void oftree_register(int i, void *fdt)
+{
+	oftree_list[i] = fdt;
+	oftree_refs[i] = 1;
+	if (i == oftree_count)
+		oftree_count++;
 }
 
 static oftree oftree_ensure(void *fdt)
@@ -80,7 +100,8 @@ static oftree oftree_ensure(void *fdt)
 	if (gd->flags & GD_FLG_RELOC) {
 		i = oftree_find(fdt);
 		if (i == -1) {
-			if (check_tree_count())
+			i = oftree_find_free();
+			if (i < 0)
 				return oftree_null();
 
 			if (fdt_check_header(fdt)) {
@@ -89,9 +110,10 @@ static oftree oftree_ensure(void *fdt)
 			}
 
 			/* register the new tree */
-			i = oftree_count++;
-			oftree_list[i] = fdt;
+			oftree_register(i, fdt);
 			log_debug("oftree: registered tree %d: %p\n", i, fdt);
+		} else {
+			oftree_refs[i]++;
 		}
 	} else {
 		if (fdt != gd->fdt_blob) {
@@ -120,10 +142,11 @@ int oftree_new(oftree *treep)
 	} else {
 		const int size = 4096;
 		void *fdt;
+		int i;
 
-		ret = check_tree_count();
-		if (ret)
-			return log_msg_ret("fla", ret);
+		i = oftree_find_free();
+		if (i < 0)
+			return log_msg_ret("fla", i);
 
 		/* register the new tree with a small size */
 		fdt = malloc(size);
@@ -134,7 +157,7 @@ int oftree_new(oftree *treep)
 			free(fdt);
 			return log_msg_ret("fla", -EINVAL);
 		}
-		oftree_list[oftree_count++] = fdt;
+		oftree_register(i, fdt);
 		tree.fdt = fdt;
 	}
 	*treep = tree;
@@ -144,8 +167,17 @@ int oftree_new(oftree *treep)
 
 void oftree_dispose(oftree tree)
 {
-	if (of_live_active())
+	int i;
+
+	if (of_live_active()) {
 		of_live_free(tree.np);
+		return;
+	}
+
+	/* The control FDT in slot 0 stays */
+	i = oftree_find(tree.fdt);
+	if (i > 0 && !--oftree_refs[i])
+		oftree_list[i] = NULL;
 }
 
 void *ofnode_lookup_fdt(ofnode node)
@@ -253,6 +285,12 @@ int oftree_new(oftree *treep)
 	return -ENOSYS;
 }
 
+void oftree_dispose(oftree tree)
+{
+	if (of_live_active())
+		of_live_free(tree.np);
+}
+
 #endif /* OFNODE_MULTI_TREE */
 
 int oftree_to_fdt(oftree tree, struct abuf *buf)
diff --git a/include/dm/ofnode.h b/include/dm/ofnode.h
index 5cd378e9735..8c0b0f742f2 100644
--- a/include/dm/ofnode.h
+++ b/include/dm/ofnode.h
@@ -388,6 +388,10 @@ static inline void ofnode_put(ofnode node)
  * This can be used to dispose of a tree that has been created (other than
  * the control FDT which must not be disposed)
  *
+ * A flat tree gives up its place in the list of current device trees once
+ * it has been disposed of as often as it was obtained. Its nodes must not be
+ * used after that.
+ *
  * @tree: Tree to dispose
  */
 void oftree_dispose(oftree tree);
-- 
2.56.1
