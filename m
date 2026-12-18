Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330FB606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 15:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l7cHGP9b
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D1F140BFC;
	Fri, 18 Dec 2026 15:44:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5ZG3tn6fFBo9; Fri, 18 Dec 2026 15:44:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4AFAD40C96
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797608665;
	b=aLs1u+JLGqwDWB72mKwaOaiL2HxDjWFSrVeb4rou8RL/Ltr2H45g321RrBXGE119uHhi
	 /ov+KG3xHNn8X9JULyXS66xIc1Kv1jABH52CSxKltmObUa2MTwDmqr+BS7e8+yjYI8REQ
	 dgMxuRyGXTW55l/INTCvHE2dZO5WVndfDDOZfNDC6Glc30pzB9FEsKN2RMWhvfrmdZY5Q
	 7noWGXgKumdOJ4zt1WjmYp6RpeBKJaB2ZsODyJaBr7TTN2b8ek192MtNjtJC61zOGkOVF
	 ziXAATLIihUVd3pnuJxvzDlNDHS54tfJUUcvcbDkb76RK06Nng2NiBSBXjSjxn8GP5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608665;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3rp7GLQKI2yl1+Lp8ncPtiD0xxc0heG7c1vOm/uQV3Y=;
	b=qJ1W0pDD3GcsvpNAWw46NsK3IT8b3plUxh3PVqjiCkRytkUBYbMYvkE5y83iIHgitODH
	 LrZa4AEi4DcE8B9djPW28Y8+AKGkcsy9CAQdwMuRqvRC9A/RDrAJhOQhkteZrKqEHem/Y
	 QkioQPO+GOwUmNqSOJ9Pi9c76GzI479dwvOACnH1AOeIdrrmIYksMUtakiUzu0mkJ8Hdl
	 2EAwn9XftNfrByDsO5YCZO2nu5tKjQc7OgQLNZMhJc24R+mEM9oHPqC6/VYC/qbwgnpum
	 TZKoilHnl36dsciIWzIvYZVmSq0OvV5o0AX7r4ruOVr2YFu5c0dJHsMK/oI5V1MmP0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797608665;
	bh=3rp7GLQKI2yl1+Lp8ncPtiD0xxc0heG7c1vOm/uQV3Y=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l7cHGP9bnhK0XBIscwyMJBC3Rfo71H9Zx5xiVrAwFULoO+SLf+8GFYn4MNw/u8Wpt
	 +vs5f/2YeQq8hp6x8+DYjLh64lcN5r9EtvP4MDD4nKkZADsYFwklhrt9KAjzq8OGMs
	 GwDS5kZalwvt8UGdzB/WvOK3D030Ruek2TzjvxS0LHOtIebjLqpbQGyDKXayAIDmJ7
	 in6o2CPdTf2rT4Mk1vQ3F2fe9vqEloZPiQCd2SDhyvP14Z2ugyKChtNrRNEdkJZivM
	 yNVM8Hr5Q541bje/KB1L95g+KNHD2ccLlR/K2/7wj/4NNXtc0ihXR2tQIJEWLWDwfB
	 puoKOhc0C0zyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4AFAD40C96;
	Fri, 18 Dec 2026 15:44:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E7F1364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5FBBA8231B
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JxI76t3SIdzx for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:44:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 991B082335
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 991B082335
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:22 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xeYPx-000000003eO-1iZN;
 Fri, 18 Dec 2026 15:44:19 +0000
Date: Fri, 18 Dec 2026 15:44:17 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Tom Rini <trini@konsulko.com>, David Lechner <dlechner@baylibre.com>,
 Daniel Golle <daniel@makrotopia.org>, Carlo Caione <ccaione@baylibre.com>,
 Jonas Karlman <jonas@kwiboo.se>, Michal Simek <michal.simek@amd.com>,
 =?iso-8859-1?Q?Rapha=EBl?= Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Peng Fan <peng.fan@nxp.com>, Padmarao Begari <padmarao.begari@amd.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 3/4] boot: release the devicetrees registered for the fixup
 event
Message-ID: <818ac307d9afcf5a77c0c9f4ede82e9161ccb3e1.1797604151.git.daniel@makrotopia.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

image_setup_libfdt() registers the devicetree it is about to hand to the
OS in order to send EVT_FT_FIXUP, and bootmeth_vbe_ft_fixup() registers
the FIT the OS came from. Both keep their entry in the ofnode registry
after the boot attempt, so the next attempts find it full.

Dispose of both trees once the event has been handled.
bootmeth_vbe_ft_fixup() has many exits, so move its work into a helper
which gets the tree passed in.

Fixes: 33ba72700b58 ("boot: Pass the correct FDT to the EVT_FT_FIXUP event")
Fixes: 8aaacd613689 ("vbe: Add fixups for a basic set of OS requests")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 boot/image-fdt.c   |  1 +
 boot/vbe_request.c | 51 +++++++++++++++++++++++++++++++---------------
 2 files changed, 36 insertions(+), 16 deletions(-)

diff --git a/boot/image-fdt.c b/boot/image-fdt.c
index b2065404a55..222b9314b5f 100644
--- a/boot/image-fdt.c
+++ b/boot/image-fdt.c
@@ -747,6 +747,7 @@ int image_setup_libfdt(struct bootm_headers *images, void *blob, bool lmb)
 		fixup.images = images;
 		if (oftree_valid(fixup.tree)) {
 			ret = event_notify(EVT_FT_FIXUP, &fixup, sizeof(fixup));
+			oftree_dispose(fixup.tree);
 			if (ret) {
 				printf("ERROR: fdt fixup event failed: %d\n",
 				       ret);
diff --git a/boot/vbe_request.c b/boot/vbe_request.c
index a1350c1a706..41af1794ba1 100644
--- a/boot/vbe_request.c
+++ b/boot/vbe_request.c
@@ -140,28 +140,17 @@ static int vbe_process_request(ofnode node, struct vbe_result *result)
 }
 
 /**
- * bootmeth_vbe_ft_fixup() - Process VBE OS requests and do device tree fixups
- *
- * If there are no images provided, this does nothing and returns 0.
+ * vbe_fixup_requests() - Process the VBE OS requests of a FIT
  *
- * @ctx: Context for event
- * @event: Event to process
- * @return 0 if OK, -ve on error
+ * @fit: FIT holding the OS image, as a tree
+ * @fixup: Fixup information from the event
+ * Return: 0 if OK, -ve on error
  */
-static int bootmeth_vbe_ft_fixup(void *ctx, struct event *event)
+static int vbe_fixup_requests(oftree fit, const struct event_ft_fixup *fixup)
 {
-	const struct event_ft_fixup *fixup = &event->data.ft_fixup;
 	const struct bootm_headers *images = fixup->images;
 	ofnode parent, dest_parent, root, node;
-	oftree fit;
 
-	if (!images || !images->fit_hdr_os)
-		return 0;
-
-	/* Get the image node with requests in it */
-	log_debug("fit=%p, noffset=%d\n", images->fit_hdr_os,
-		  images->fit_noffset_os);
-	fit = oftree_from_fdt(images->fit_hdr_os);
 	root = oftree_root(fit);
 	if (of_live_active()) {
 		log_warning("Cannot fix up live tree\n");
@@ -229,4 +218,34 @@ static int bootmeth_vbe_ft_fixup(void *ctx, struct event *event)
 
 	return 0;
 }
+
+/**
+ * bootmeth_vbe_ft_fixup() - Process VBE OS requests and do device tree fixups
+ *
+ * If there are no images provided, this does nothing and returns 0.
+ *
+ * @ctx: Context for event
+ * @event: Event to process
+ * @return 0 if OK, -ve on error
+ */
+static int bootmeth_vbe_ft_fixup(void *ctx, struct event *event)
+{
+	const struct event_ft_fixup *fixup = &event->data.ft_fixup;
+	const struct bootm_headers *images = fixup->images;
+	oftree fit;
+	int ret;
+
+	if (!images || !images->fit_hdr_os)
+		return 0;
+
+	/* Get the image node with requests in it */
+	log_debug("fit=%p, noffset=%d\n", images->fit_hdr_os,
+		  images->fit_noffset_os);
+	fit = oftree_from_fdt(images->fit_hdr_os);
+	ret = vbe_fixup_requests(fit, fixup);
+	if (oftree_valid(fit))
+		oftree_dispose(fit);
+
+	return ret;
+}
 EVENT_SPY_FULL(EVT_FT_FIXUP, bootmeth_vbe_ft_fixup);
-- 
2.56.1
