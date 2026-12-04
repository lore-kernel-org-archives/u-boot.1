Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2445606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 04:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XzpBEbjM;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XAWCMgEu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4A3F940D7D;
	Fri,  4 Dec 2026 04:43:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PI6Oj7QZaNJl; Fri,  4 Dec 2026 04:43:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 09A0640D75
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796359412;
	b=EOTn3s+w9Gp8IYVjWw+rFL8T9HjNlW7f2DksFZvKPPoZ9ywIhxRSTPh2gXS7Kih/CEB+
	 ekmFKAkV2GDDrhfiUURix0H3AZFCYWWIJTVlBer4ET2x+YWdd8GZ7mNy2XhIF+25YdyfB
	 nHfhsPUgA6kEiPXTyHAhku09RqxCGlGZ2bLWmkqWvxaBynurglMpwf9wPVfxaUlAWSxqJ
	 Xijaf0vAQyX5ACMflbM40Bi6SJlUSGV/qdBfenhLS/I+yI/Lz5tdaziMwMsZm1qO3y3Wk
	 l3e/Et+gdjzwMdmr0xuI6IL4uUj0U/eIs3nTrwbYRileDl2Vm4Hw8qjlycv6y+/zTUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796359412;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Bld/70bWYSRvgEwDgZKo8CQI6H7SwMbEztWE7kafdFo=;
	b=XdGblL2Jm13TNOIJ2l1SPQ6ounQo7ZxF9uawSDM5fVc1C602+oP4fKn91zebXlY4JTFi
	 PDTN6+4+G1oZQM2HHj1N3UDaDUeFtgbVqMGZzrLgCovHQ9s/5wLH5KWqNE9drDVkqOdWP
	 AU8Itlj1xZAEvYBXvKFv+42EYmrSKt4QOEVH9y78ZoFsPqax2eixbHT6Nk824EeYy2AmW
	 kdUXvI6JP5PXDjocmugIXAIgzXJ6momcyK7zwaK5Ycx+nsvvyj9NBcHZ0Sv2xPZZnbvLP
	 AkfhbiIVTfUYVyT6nLwEVZ9BFo0aH1IaD3ysGLbWe+IadEGIOBqhX6MY6sfHTXIJ+2Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796359412;
	bh=Bld/70bWYSRvgEwDgZKo8CQI6H7SwMbEztWE7kafdFo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XzpBEbjMHHjGWFObXDu3cJXFsZ0bp8/Oq4cBquoaPJNfYfUssFxQHRi3B/LfjWz3X
	 bC13qaz5ph3x1gfJTRbjobUlS6F7IvvvhJDJtzX6iPDdYZ/YPViOFagyOdaT9i17wE
	 o2B8MRKWmV+jgq+V1/CBsQVS8Jst8nj1ntMzcDZ1Q6NAuXst3q6C7QwDDaP0ThtxVg
	 Sw82kCG9Ou3g72l2X8GSpA9HBaWmt9hCWD/Tc3BtE+v0wcDRanL6HavM5erM+bUfwP
	 JsjeoJIE+uLFzYEAiv9t/qOCnlQNzwjjeAW8ozUYl076bZqSz39rk5AiB+Ebvzz/iM
	 Jgeo0jW1K6eow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 09A0640D75;
	Fri,  4 Dec 2026 04:43:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 03A8DE0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 02:38:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E9E4860898
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 02:38:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G6Y25fbn3SZP for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 02:38:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D77C3613E8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52e; helo=mail-pg1-x52e.google.com;
 envelope-from=congthanh.ml.2509@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=XAWCMgEu
Received: from mail-pg1-x52e.google.com (mail-pg1-x52e.google.com
 [IPv6:2607:f8b0:4864:20::52e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D77C3613E8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 02:37:59 +0000 (UTC)
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cde4b4e936fso850078a12.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 18:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796351879; x=1796956679;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Bld/70bWYSRvgEwDgZKo8CQI6H7SwMbEztWE7kafdFo=;
 b=XAWCMgEuogng2/zhK9loWhn7nQi7mko/GVVFHGd9W0vKHe6jYaYzcFKhat0DTYqutU
 +GN3ku6+Ua6leQ4EWQrp2ISq7BGlu5VyF7qeoMCBUivHVat+rFZCm/1ZoG3g1GI6qnli
 3KClyrHMDh9IZRyUEiP3sU6qx5n6THR/UV6NLRNcmMjsb4plWtEvXKV40xWp8Cj02HUc
 hTj6yp812jxKULdhKtr3kIor4urLZ8WKa578vdb9C/PNdbFhpvknQIauMsI7QnhbmbWv
 1ZX9fUnALFPQtfMO9V0dUS0pkyw1Tnz7+Tn2I593wXa3k1RygnyrWneRUa6O6YNxWY9U
 ShDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796351879; x=1796956679;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Bld/70bWYSRvgEwDgZKo8CQI6H7SwMbEztWE7kafdFo=;
 b=ChUnM+g+od9YOQqyut748wSNlym1hOo6dqupbUoLWCxzsxLNMdihUsxCIoWoGDQpXb
 cKypOKBNvSKlDfRFhHxfJwBeGp25SklIsEftW2VKJBglDxSJBGJMyHPHxmrRjYyoAEok
 a4Ee45+/T2wx8OxbK4dIYO3QHkJhzS5XNl8/L61Xue0d6a3dnzDWLMXiWjwRK7YC0C+4
 LNg+n+1kRudX0F6jf1mna7dE4fgi/FiuUxbkOe9ZF8mbGameMPdA3MzsuQab8U93wFfN
 pOqjAYK8I+bgwjBL3A93elKSAGToNFOnUyDLFsYCQQderWNlxy3B43OYvA8nbkmEiOKu
 EHVQ==
X-Gm-Message-State: APuU4Z/BxLN3w0A1GA6QDeXjjIk3RoG2c9FmREnNardMRb0J/KYNSNwd
 Zir1wtQJtxcloBEKKNILnJJl+mKFMrg6Hw0flW3x0JS6tgw7mqOeCifjI6XWR70=
X-Gm-Gg: AZFdTZdFwx+nstBGKA3oneNEUFgYPcdoDwfSxIVk2BylJ77l1+yRbcTsDPuQl4U6DZ0
 JBjUyGeo3PSigQVWdfzji5/HsnqSGbbXjlMXXZzlVN1RKg5/MJFFc4zL/PveSBS2sPRFLlPb2sJ
 eM+z2Oz/ylEq9u98ponQ7fljcpZK8qz/+9cB/BcY8YjUlANEIkstUITCf8UUQ5Py4AHaH8k3BDs
 4iCnhntNNAZbJgbc5PDOHZBoSAV6XvX6rLZjm5m/gxM4KNSbe39eFK5YTxZaNzKeD/+qhna+JVQ
 fNqSx0Q+3XG8aCkPvkGNdxv9qczilInJ7sX9Tlkde1c3GfSApNxgFk/BcpsBBj+NqBTw+405x3W
 V/woFda2d4KKdscwjQ7qcZjXSMyIBytNyAu1Zl7nE32s+mJM++3P85eHV+wNVA+UrwKZyMGmL3E
 1RlvSi335aWRRdJg+PBtdogiOZ2nRDjTPM6hiq+wiKqpyY9NNK0AuAas7XSZ95LEYrIwYHQSCDA
 t2BSvBTDG6446og2bCkZ8H2mebdX57BzD2X40T2EXOY3zQY0Mc8GSv03Wx9GfXem6IR//LCU4hz
 oLPTrUvD6MimI/w/xXhLSG7P9FAycZ8R2Y3kMys8xA==
X-Received: by 2002:a17:90b:4b12:b0:3ac:67cc:3ca2 with SMTP id
 98e67ed59e1d1-3b5cb634744mr3175941a91.2.1796351878682; 
 Thu, 03 Dec 2026 18:37:58 -0800 (PST)
Received: from CONGTHANH ([2405:4802:703:8c30:8dda:609b:7346:d02d])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237fd91dsm395483a12.29.2026.12.03.18.37.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 18:37:58 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: u-boot@lists.u-boot-project.org,
	Tom Rini <trini@konsulko.com>
Cc: Simon Glass <sjg@chromium.org>, Daniel Golle <daniel@makrotopia.org>,
 Quentin Schulz <u-boot@0leil.net>
Subject: [RFC PATCH] boot: fit: Accept Rockchip 2017.09 signature layout per
 key
Date: Fri,  4 Dec 2026 09:37:49 +0700
Message-ID: <20261204023749.159339-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 04:43:30 +0000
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

Rockchip's U-Boot, based on 2017.09, and its mkimage sign a FIT
configuration over the nodes listed in hashed-nodes and leave only the
"data" property out, so data-size and data-position of external data
are signed. Leaving only "data" out is what U-Boot itself did in 2017.
The verifier has left data-size and data-position out since
commit c522949a29d4 ("rsa: sig: fix config signature check for fit
with padding"), data-offset since commit 8edecd3110e6 ("fit: Fix
verification of images with external data"), and mkimage has done the
same since commit 0abe3323f506 ("mkimage: fit: Fix signing of configs
with external data"). Rockchip's mkimage also adds /configurations to
hashed-nodes, which U-Boot's never did, and since
commit 2092322b31cc ("boot: Add fit_config_get_hash_list() to build
signed node list") the verifier builds the node list from the
configuration instead of reading hashed-nodes.

The two layouts now hash different bytes: a FIT with external data
signed by Rockchip's mkimage does not verify in U-Boot, and a FIT with
external data signed by U-Boot's mkimage does not verify in Rockchip's
U-Boot, whose loader for FITs in a boot partition takes external data
only. A board that moves from Rockchip's U-Boot cannot boot
the FITs it already holds, for example in A/B slots.

Add FIT_SIGNATURE_ROCKCHIP_2017, and TOOLS_FIT_SIGNATURE_ROCKCHIP_2017
for fit_check_sign. A key in the control devicetree with
signature-layout = "rockchip-2017" checks configuration signatures in
Rockchip's layout: the node list built from the configuration, plus
/configurations, with only "data" left out. The bytes hashed are a
superset of the ones of the current layout. The FIT never selects the
layout, each key gives one layout with no second try, and hashed-nodes
is still not read, so the signature must cover every image the
configuration references, as in the current layout: Rockchip's mkimage
signs only kernel and fdt when sign-images is not given, and a FIT
whose configuration also references a ramdisk is then refused. A key
with another value is refused. The property is read only on keys with
required = "conf", the keys that check configurations; keys without it
and image signatures are not affected. SPL has no such option and
refuses a key with the property.

With required-mode = "any" and required = "conf" on both keys, a
board can hold the old key with the property and a new key without it,
so a slot signed either way boots while the slots move to the new key.

Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
I used Claude to investigate the issue and draft the patch and commit
message, and Codex to review the patch.

RFC, three questions before tests and documentation:
- Is a path for Rockchip's layout acceptable at all, given that it only
  serves boards moving off Rockchip's U-Boot?
- Is the key in the control devicetree the right place to declare the
  layout, and is signature-layout a good name? An earlier version
  tried the Rockchip layout after a failed mainline check. I dropped it:
  the FIT then chose which check ran, and the first error was lost.
- If the direction is fine, v2 adds test_vboot.py cases, among them a
  Rockchip-signed FIT whose configuration references a ramdisk left
  out by sign-images (refused), and a section in
  doc/usage/fit/signature.rst.

The case behind it: an RK3566 gateway with A/B slots, each holding a
FIT signed by Rockchip's mkimage (external data), moving to mainline
U-Boot. Re-signing the slots for mainline first does not help: until
the bootloader is replaced, Rockchip's U-Boot refuses them. A FIT
carrying both layouts could not be made with the stock tools either
(re-signing with mainline mkimage -F broke the Rockchip signature).

Tested on next (b087acc3a357):
- boot/image-fit-sig.o with W=1, before and after: sandbox with the
  option off and on, generic-rk3568 (arm64) with it on; no warnings.
  Full sandbox builds with the option off and on, and a tools-only
  build with it on: no warnings.
  The sandbox builds had EFI_CAPSULE_AUTHENTICATE off, as efitools is
  not installed on the build host.
- fit_check_sign from this patch, with throw-away RSA-4096 keys: k1
  signs with Rockchip's 2017.09 mkimage, k2 with this mkimage, both with
  external data at 0x1000. Control devicetree with k1 marked
  "rockchip-2017", k2 unmarked, required-mode "any":
    Rockchip-signed (k1)                     verified
    mainline-signed (k2)                     verified
    mainline-signed with k1 (marked key)     refused
    Rockchip-signed, data-size changed       refused
    Rockchip-signed, a config property
      changed                                refused
    Rockchip-signed, hashed-nodes = "/"      verified (not read)
    k1 marked "foo"                          k1 refused
    k1 unmarked                              Rockchip-signed refused
    k1 without required = "conf"             Rockchip-signed refused
    Rockchip-signed without sign-images,
      config also refers to a ramdisk        refused (Rockchip's
                                             verifier: verified)
  Rockchip's own fit_check_sign still refuses both mainline-signed FITs.
- test/py -k vboot on sandbox (37 tests): all pass with the option
  off and on. The host has Python 3.10, so filelock 4.1.0 was used in
  place of the pinned 4.2.10.
- An earlier version (the retry one) ran in U-Boot loaded over USB on an
  RK3566 board: with verify=yes and the release key required, it booted
  a slot FIT signed by Rockchip's mkimage. This version has not run on
  the board.

 boot/Kconfig         | 19 +++++++++++++++++++
 boot/image-fit-sig.c | 43 ++++++++++++++++++++++++++++++++++++++++---
 tools/Kconfig        |  8 ++++++++
 3 files changed, 67 insertions(+), 3 deletions(-)

diff --git a/boot/Kconfig b/boot/Kconfig
index 8eff7035d..ef2547389 100644
--- a/boot/Kconfig
+++ b/boot/Kconfig
@@ -164,6 +164,25 @@ config FIT_SIGNATURE_MAX_SIZE
 	  device memory. Assure this size does not extend past expected storage
 	  space.
 
+config FIT_SIGNATURE_ROCKCHIP_2017
+	bool "Configuration signatures in the layout of Rockchip's 2017.09 mkimage"
+	depends on FIT_SIGNATURE
+	help
+	  Rockchip's U-Boot 2017.09 and its mkimage sign a FIT configuration
+	  over more bytes than U-Boot does now: every property except "data",
+	  as U-Boot's own mkimage did before v2023.01, so the size and
+	  position of external data are signed, and the /configurations node
+	  too. A board that moves from Rockchip's U-Boot carries FITs signed
+	  that way. With this option, a key in the control devicetree that
+	  has signature-layout = "rockchip-2017" checks configuration
+	  signatures in that layout, and only in that layout. Image
+	  signatures and keys without the property are not affected. The node
+	  list is still built from the configuration; hashed-nodes is not
+	  read, so the signature must cover every image the configuration
+	  references. Only keys with required = "conf" read the property.
+	  This is for U-Boot proper: SPL has no such option and refuses a key
+	  with the property.
+
 config FIT_CIPHER
 	bool "Enable ciphering data in a FIT uImages"
 	depends on DM
diff --git a/boot/image-fit-sig.c b/boot/image-fit-sig.c
index 5a2c6316b..8487bd541 100644
--- a/boot/image-fit-sig.c
+++ b/boot/image-fit-sig.c
@@ -470,12 +470,20 @@ static int fit_config_check_sig(const void *fit, int noffset, int conf_noffset,
 		FIT_DATA_POSITION_PROP,
 		FIT_DATA_OFFSET_PROP,
 	};
+	static char * const rk2017_exc_prop[] = {
+		FIT_DATA_PROP,
+	};
 	char *node_inc[IMAGE_MAX_HASHED_NODES];
 	char hash_buf[FIT_MAX_HASH_PATH_BUF];
 	struct image_sign_info info;
+	int exc_count = ARRAY_SIZE(exc_prop);
+	char * const *exc = exc_prop;
 	const uint32_t *strings;
+	const char *layout;
 	uint8_t *fit_value;
 	int fit_value_len;
+	int layout_len;
+	int rk2017 = 0;
 	int max_regions;
 	char path[200];
 	int count;
@@ -496,15 +504,44 @@ static int fit_config_check_sig(const void *fit, int noffset, int conf_noffset,
 		return -1;
 	}
 
+	/*
+	 * The key comes from the control devicetree, which is trusted; it may
+	 * say that it signs in the layout of Rockchip's 2017.09 mkimage. The
+	 * FIT itself never chooses the layout.
+	 */
+	layout = fdt_getprop(key_blob, required_keynode, "signature-layout",
+			     &layout_len);
+	if (layout) {
+		if (!CONFIG_IS_ENABLED(FIT_SIGNATURE_ROCKCHIP_2017) ||
+		    layout_len != (int)sizeof("rockchip-2017") ||
+		    memcmp(layout, "rockchip-2017", layout_len)) {
+			*err_msgp = "Unsupported signature layout of the key";
+			return -1;
+		}
+		rk2017 = 1;
+	}
+
 	/* Build the node list from the config, ignoring hashed-nodes */
-	count = fit_config_get_signed_nodes(fit, conf_noffset,
-					    node_inc, IMAGE_MAX_HASHED_NODES,
+	count = fit_config_get_signed_nodes(fit, conf_noffset, node_inc,
+					    IMAGE_MAX_HASHED_NODES - rk2017,
 					    hash_buf, sizeof(hash_buf));
 	if (count < 0) {
 		*err_msgp = "Failed to build hash node list";
 		return -1;
 	}
 
+	/*
+	 * Rockchip's mkimage also hashes /configurations and leaves only the
+	 * data property out. fdt_find_regions() walks the FIT in structure
+	 * order, so adding the path at the end of node_inc does not change
+	 * the order of the bytes hashed.
+	 */
+	if (rk2017) {
+		node_inc[count++] = (char *)FIT_CONFS_PATH;
+		exc = rk2017_exc_prop;
+		exc_count = ARRAY_SIZE(rk2017_exc_prop);
+	}
+
 	debug("Hash nodes (%d):\n", count);
 	for (int i = 0; i < count; ++i)
 		debug("   '%s'\n", node_inc[i]);
@@ -518,7 +555,7 @@ static int fit_config_check_sig(const void *fit, int noffset, int conf_noffset,
 
 	/* Get a list of regions to hash */
 	count = fdt_find_regions(fit, node_inc, count,
-				 exc_prop, ARRAY_SIZE(exc_prop),
+				 exc, exc_count,
 				 fdt_regions, max_regions - 1,
 				 path, sizeof(path), 0);
 	if (count < 0) {
diff --git a/tools/Kconfig b/tools/Kconfig
index e151b3021..7f1b6de07 100644
--- a/tools/Kconfig
+++ b/tools/Kconfig
@@ -71,6 +71,14 @@ config TOOLS_FIT_SIGNATURE_MAX_SIZE
 	depends on TOOLS_FIT_SIGNATURE
 	default 0x10000000
 
+config TOOLS_FIT_SIGNATURE_ROCKCHIP_2017
+	bool "Rockchip 2017.09 configuration signature layout in the tools builds"
+	depends on TOOLS_FIT_SIGNATURE
+	help
+	  Check configuration signatures in the layout of Rockchip's 2017.09
+	  mkimage in the tools builds (fit_check_sign), for keys that ask for
+	  it, as FIT_SIGNATURE_ROCKCHIP_2017 does in U-Boot.
+
 config TOOLS_FIT_VERBOSE
 	def_bool y
 	help

base-commit: b087acc3a35723739373fe074066cd17a95c123b
-- 
2.34.1

