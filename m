Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C55606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=d7GAWk17;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C34Gq0zp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E064A40AE3;
	Wed, 23 Dec 2026 23:48:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HaryvEnUYRjp; Wed, 23 Dec 2026 23:48:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F25F740B3C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069726;
	b=BXwRtA0+3Nw+qE9SQ3xXPysog1p9+iLzwZ5PRqulGLaEGIX0DjQkK6vyccs7X5i/pvPC
	 4Ki14n9J1D5qoHpAt7ymSUAxoA0QHGvTgyG35LkgZZ1QnX3ROskcU5EToRO8ztZA3JhPh
	 Dw2LRX6PAVibNSlnEQAE6mDDOMvCsWj+I9AD7Ab+/pzZOW0LeGodi+STTPf/iWyWPP8Dt
	 G8N7wtdgpx3P9f1Jc33fRDAQNm/yFzA42vZINnu1LiG7ZcMjYLFzTXDvFB4heKdLYK2Jn
	 lJsg5RoMD4orQoxgtM+TLxDdiemsKf0RCgOKfLJTWPrVQ94zZvxlJgOK4OASdLwjC2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069726;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=yw3Y5B6gwoDgrb/oNRRRTMEpTkutDqD26Pei5KCT3KU=;
	b=nYcuNZ08ugNS2yY/g0yjlMDIVwFZGlKt2y8j7/Hrz4Hx2/a9/jLem9CLdBv2Vzwf3GD9
	 BrsKOQ6q/e7NvRhmG14swEXF2Wq/BSB90FCAcgh3nokOSoU4rG0aZkBE+PKNahckiuCDU
	 gmPnZ7cX0vF3AqS4E7kBR1xntU/zccaY5IdHNoQ3BmjhqJQHY6pPIHuQnMmYip1Xq4Hkd
	 4gGrEKpX9jaQV2pjnCnXqIOQ49+/dvgOLl4K8LgG7PRxmHxPkIRITFzokDALObCKZKRXT
	 ROv2392OeeVdZmEpDBvzaazbIymuAUFmIfFIOrSIXEoPzbSTs0xaSPaobUu+9D1nwgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069726;
	bh=yw3Y5B6gwoDgrb/oNRRRTMEpTkutDqD26Pei5KCT3KU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=d7GAWk173ytF5FDHIOjdbT7bGJUqdAA/K4JrO/50ZU1OmYQkSGwMQUzzVgyMi2hjR
	 sCV59QhkNjxdSYSx2kXgtwr7Psf5WOoatMKCRj5blCEg3j+QR5EGcDMOnDv+jpAR0X
	 dP8XTLWggxiG6NQFy0Sba8rnbaUV3wWbwkxj0BI3oH0avnlqKG919kTU6UMUZ/Q3bo
	 bJHrvOonZJJRL9W8BfRRdxxR4QS51JsmzQvstZkl9awG4mQSYOj4AbUZHXDR4KBQx/
	 TgppA/NevnTHCrv1V5VrOhVj8zAEMYmUyCobbPkinNtpgvP6uJ8qakI/Wo1NT6cPuE
	 GFB4uUyjoZl2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F25F740B3C;
	Wed, 23 Dec 2026 23:48:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BCD942A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4184880FA3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ORQQis02SJL4 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 65BCA80F33
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=C34Gq0zp
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 65BCA80F33
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2C6CD60E10;
 Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3B0DD1F000DA;
 Wed, 23 Dec 2026 23:48:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798069702;
 bh=yw3Y5B6gwoDgrb/oNRRRTMEpTkutDqD26Pei5KCT3KU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=C34Gq0zpsrGZvKd4yxdihB5mKg0O1SoYlOxjG3XEPac/9L5mnI10GC6pO0ZY3CaUR
 aFFIs00hx66mFFgP/SQS0o3K+Da4YoVz3jBkITJhgwCeVafRJrn9k3ulD/+4ZaxoS5
 67k49OdoLdYAgq8Y9oKQVcIm2Hj/KvmO3t1RSAfxnglqrRd6YHJneku0XWPzjfJebR
 kGmt9KrQpeeX6+7jwIVwh5zPePXgyC9+UduRYcJJMWrpBl0Un440vk7/DEbqp9eRqA
 uGyg8kHPhjIyKJhTbQgM8iiO8Ip6kp+kSMVtgI2u5/8wnfb1ysz/ea15SXnTh5G14L
 CBqnZvRhZedDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id BECF95722A;
 Wed, 23 Dec 2026 23:48:21 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 23 Dec 2026 23:48:12 +0000
Subject: [PATCH 8/8] test: dm: scsi: access a disk with more than 2^32 blocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-scsi-above-2tib-v1-8-9d4eb81deb03@iav.lv>
References: <20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv>
In-Reply-To: <20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv>
To: Tom Rini <trini@konsulko.com>, 
 Mark Langsdorf <mark.langsdorf@gmail.com>, Andre Przywara <osp@andrep.de>, 
 u-boot@lists.u-boot-project.org, Gabe Black <gabeblack@chromium.org>, 
 Hung-Te Lin <hungte@chromium.org>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Piotr Wilczek <p.wilczek@samsung.com>
Cc: Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 =?utf-8?q?=C5=81ukasz_Majewski?= <l.majewski@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Denis Mukhin <dmukhin@ford.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Ricardo Pardini <ricardo@pardini.net>, Shi Liang <dolphine1209@gmail.com>, 
 Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3690; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=CBkHlVqJXpkm0s94lOycxcP4MLdwCgT82Q/YQHdREtQ=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6sYdUOO9/XB7d//7E/6/NmxZvZ9fwv/wvKOuby5ILl
 zf8/H3VuKOUhUGMi0FWTJFlwiGNWxlLrv719zB/ADOHlQlkCAMXpwBMxEuJ4X++cUpS9qaUSWJF
 u2Zr9On7G7g8r58Yr3n51IJFKWLrn/swMkwpda6OiF5Vbp4dftiv+rS1XivjlRzZd5vubHXjE33
 KwgYA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

Check the capacity, reads and writes below, above and across block 2^32.
The disk is a sparse file, created and removed by the test.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/sandbox/dts/test.dts |  7 +++++
 test/dm/scsi.c            | 69 +++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 76 insertions(+)

diff --git a/arch/sandbox/dts/test.dts b/arch/sandbox/dts/test.dts
index 4e4bc871be0..3fb427c6636 100644
--- a/arch/sandbox/dts/test.dts
+++ b/arch/sandbox/dts/test.dts
@@ -1671,6 +1671,13 @@
 		sandbox,filepath = "scsi.img";
 	};
 
+	/* This is used for the large-disk SCSI test */
+	scsi-large {
+		status = "disabled";
+		compatible = "sandbox,scsi";
+		sandbox,filepath = "scsi-large.img";
+	};
+
 	sound {
 		compatible = "sandbox,sound";
 		cpu {
diff --git a/test/dm/scsi.c b/test/dm/scsi.c
index 66859c991df..6f364b3832a 100644
--- a/test/dm/scsi.c
+++ b/test/dm/scsi.c
@@ -3,13 +3,23 @@
  * Copyright (C) 2015 Google, Inc
  */
 
+#include <blk.h>
 #include <dm.h>
+#include <os.h>
 #include <part.h>
 #include <scsi.h>
+#include <dm/device-internal.h>
+#include <dm/lists.h>
+#include <dm/root.h>
 #include <dm/test.h>
 #include <test/test.h>
 #include <test/ut.h>
 
+#define LARGE_FILE	"scsi-large.img"
+#define LARGE_BLKSZ	512
+#define LARGE_LIMIT	(1ULL << 32)
+#define LARGE_BLOCKS	(LARGE_LIMIT + 0x800)
+
 /* Test that sandbox SCSI works correctly */
 static int dm_test_scsi_base(struct unit_test_state *uts)
 {
@@ -36,3 +46,62 @@ static int dm_test_scsi_base(struct unit_test_state *uts)
 	return 0;
 }
 DM_TEST(dm_test_scsi_base, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+/* Test access to a disk with more than 2^32 blocks */
+static int dm_test_scsi_large(struct unit_test_state *uts)
+{
+	char low[LARGE_BLKSZ], high[2 * LARGE_BLKSZ], buf[2 * LARGE_BLKSZ];
+	const lbaint_t limit = (lbaint_t)LARGE_LIMIT;
+	const off_t last = LARGE_BLOCKS * LARGE_BLKSZ - 1;
+	struct udevice *dev, *blk;
+	struct blk_desc *desc;
+	ofnode node;
+	bool ok;
+	int fd, ret;
+
+	if (sizeof(lbaint_t) < sizeof(u64))
+		return -EAGAIN;
+
+	node = ofnode_find_subnode(oftree_root(oftree_default()), "scsi-large");
+	ut_assert(ofnode_valid(node));
+	ut_assertok(lists_bind_fdt(dm_root(), node, &dev, NULL, false));
+
+	/* Not every filesystem can hold a sparse file of this size */
+	fd = os_open(LARGE_FILE, OS_O_RDWR | OS_O_CREAT | OS_O_TRUNC);
+	ut_assert(fd >= 0);
+	ok = os_lseek(fd, last, OS_SEEK_SET) == last && os_write(fd, "", 1) == 1;
+	os_close(fd);
+	if (!ok) {
+		os_unlink(LARGE_FILE);
+		return -EAGAIN;
+	}
+
+	/* The driver keeps the file open after the unlink */
+	ret = device_probe(dev);
+	os_unlink(LARGE_FILE);
+	ut_assertok(ret);
+
+	ut_assertok(scsi_scan_dev(dev, false));
+	ut_assertok(blk_get_from_parent(dev, &blk));
+	desc = dev_get_uclass_plat(blk);
+	ut_asserteq_64(LARGE_BLOCKS, desc->lba);
+	ut_asserteq(LARGE_BLKSZ, desc->blksz);
+
+	/* A truncated block number would hit the low block */
+	memset(low, 'l', sizeof(low));
+	memset(high, 'h', sizeof(high));
+	ut_asserteq(1, blk_write(blk, 8, 1, low));
+	ut_asserteq(1, blk_write(blk, limit + 8, 1, high));
+	ut_asserteq(1, blk_read(blk, 8, 1, buf));
+	ut_asserteq_mem(low, buf, LARGE_BLKSZ);
+	ut_asserteq(1, blk_read(blk, limit + 8, 1, buf));
+	ut_asserteq_mem(high, buf, LARGE_BLKSZ);
+
+	/* Cross the limit in one request */
+	ut_asserteq(2, blk_write(blk, limit - 1, 2, high));
+	ut_asserteq(2, blk_read(blk, limit - 1, 2, buf));
+	ut_asserteq_mem(high, buf, sizeof(high));
+
+	return 0;
+}
+DM_TEST(dm_test_scsi_large, UTF_SCAN_PDATA | UTF_SCAN_FDT);

-- 
2.53.0


