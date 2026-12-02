Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B15606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LFXYMcNO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 537DB80E7F;
	Wed,  2 Dec 2026 13:30:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mN55Hdz9k-Uy; Wed,  2 Dec 2026 13:30:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 29DFC810E4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218254;
	b=TXnl99EYnIK0Gla2AtTQ2K8YfBfs8MlZlRDdZGHaYnhRpDTvu/xCkM3crVdxuMcz7rW1
	 dq+R1d1TEra/tUxGa5pTlzeUtrL2uHGwfLSSmsZ/UyOf0qQVyMGRfpHEOeBB8MunZD6eR
	 oq7f+V65IZQuy9POluhp/MXNU2gHSjgjGWmaE8ZFi7VNdbslAYh4DEwK3JikUfjUhZrT1
	 ibrjzqCZKCNSDzsCkEoCNrZ1/OfSDJ46sG3f6BJ3DmuzelncGldM59XQcEPZwN9+W4whq
	 giSzMNCzd1Qrm+H+fmcmqrdout1icxeRkCB0ml2qnhrp7Im0HUEOy/Yu1YN4P1+NgQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218254;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=O12ocAKBpbSngEf+ixLw3ZzRDUZaAL+AgVTqaIP0eQ8=;
	b=phT4kK5t1ISlbbKDsjTVP846++35j2EjPpY1DBPuqoUFHc0dj0RCg83JcyZu5IeVGWMw
	 itI67ujPK3K+pSO0B7oEB5gTE7dF3KaLvR6vgSthvA4qWGRn5tp57pPm+HPwMTldY5vJ+
	 EdnfZH2eqAVZjrm1UXLyRAKoFkIQrMZpAt8PsRj/gflyNqcMBohhOvMLxUvDGbQukOwX7
	 R1vkuoXQTbt7E8AUKmM6Sl7T8wzOcIUHVMaq7hdzR6bR3xgvWw0zs6TNUo233sPqWfMNq
	 ez2UW5BpQmDqUzHusmPuD4nBwLQyB6WVzIlK5doiBfJzgTGArEip3RWi2yRI5fKDZ1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218254;
	bh=O12ocAKBpbSngEf+ixLw3ZzRDUZaAL+AgVTqaIP0eQ8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LFXYMcNOzfBkCE7jqMI163omYikl2YoLCeKeZCRW3YxGHibnD+Ww6hSlkBhxJAei6
	 oxrp/RfuOCKgryD4Qg4BD+zWNbUI895iWLkeWhh8EZtPdht1w8PqKbdvyvlUQPKUO7
	 9jqZvNCOc5Yvrdwmyq6Cf9klAjgS7AXNVvZU5QzY896ZP2UHaLSatpVTPYhG6PDU52
	 pTybJtx75sAvxqhFiZvr7lYeJnqbPdQuAYChmhIf09R/QWryg3JLpqkQBelhbIJpHl
	 T2V7PssiZFVJx6daGbcDCp2VPMLV3hJODfrqk1Ew4ebCgbjuM6kzwVQtkDylq7/u5W
	 66L1f/Fnj008A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29DFC810E4;
	Wed,  2 Dec 2026 13:30:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E7352BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:58:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 742EC40466
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:58:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id incCmeVKiTLw for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:58:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 226DC40179
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:470:71:6b::3"
X-Greylist: delayed 524 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 02 Dec 2026 10:58:07 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=FreeBSD.org
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2001:470:71:6b::3;
 helo=mail.anongoth.pl; envelope-from=pkubaj@anongoth.pl; receiver=<UNKNOWN> 
Received: from mail.anongoth.pl (mail.anongoth.pl [IPv6:2001:470:71:6b::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 226DC40179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:58:06 +0000 (UTC)
Received: by mail.anongoth.pl (Postfix) id EE2ED5FEF6;
 Wed, 02 Dec 2026 11:49:16 +0100 (CET)
Authentication-Results: mail.anongoth.pl;
 dmarc=fail (p=none dis=none) header.from=FreeBSD.org
From: Piotr Kubaj <pkubaj@FreeBSD.org>
To: u-boot@lists.u-boot-project.org
Cc: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 Tom Rini <trini@konsulko.com>, Piotr Kubaj <pkubaj@FreeBSD.org>
Subject: [PATCH] tools: mtk_image: fix image generation on big-endian hosts
Date: Wed,  2 Dec 2026 11:49:12 +0100
Message-ID: <20261202104912.28308-1-pkubaj@FreeBSD.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:30:51 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MediaTek BootROM headers are little-endian, but a few fields are
handled in host byte order. This goes unnoticed on little-endian hosts,
where the conversion macros expand to nothing:

- mtk_image_verify_gfh() passes the single-byte flash_type through
  le32_to_cpu(), so on a big-endian host the comparison never matches.
  As mkimage verifies the image it has just written, creating any image
  with a GFH header fails:

    $ mkimage -T mtk_image -a 0x201000 -e 0x201000 \
        -n "media=emmc;arm64=1" -d bl2.bin bl2.img
    mkimage: Failed to verify header of bl2.img

- put_ghf_header() stores hdr_size, sig_size and jump_offset of the
  GFH_FILE_INFO header without cpu_to_le32().

- mtk_nand_header_hsm_info() and mtk_nand_header_spim_info() read the
  32-bit page_size and spare_size with le16_to_cpu(). On a big-endian
  host the result is 0, so the GFH header is looked up at the wrong
  offset.

- mtk_nand_header_put_spim() stores the CRC16 of the SPIM header in
  host byte order.

Drop the conversion of flash_type and convert the other fields with the
macros matching their size.

With this change the images generated on powerpc64 for every media and
NAND header type are identical to the ones generated on x86_64, and
mkimage -l recognizes them. Nothing changes on little-endian hosts.

Signed-off-by: Piotr Kubaj <pkubaj@FreeBSD.org>
---
 tools/mtk_image.c        | 8 ++++----
 tools/mtk_nand_headers.c | 9 +++++----
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/tools/mtk_image.c b/tools/mtk_image.c
index 1b1aed59..3f89a33d 100644
--- a/tools/mtk_image.c
+++ b/tools/mtk_image.c
@@ -278,7 +278,7 @@ static int mtk_image_verify_gfh(struct gfh_header *gfh, uint32_t type, int print
 	if (strcmp(gfh->file_info.name, GFH_FILE_INFO_NAME))
 		return -1;
 
-	if (le32_to_cpu(gfh->file_info.flash_type) != type)
+	if (gfh->file_info.flash_type != type)
 		return -1;
 
 	if (print)
@@ -572,9 +572,9 @@ static void put_ghf_header(struct gfh_header *gfh, int file_size,
 	gfh->file_info.load_addr = cpu_to_le32(load_addr - sizeof(*gfh));
 	gfh->file_info.total_size = cpu_to_le32(file_size - dev_hdr_size);
 	gfh->file_info.max_size = cpu_to_le32(file_size);
-	gfh->file_info.hdr_size = sizeof(*gfh);
-	gfh->file_info.sig_size = SHA256_SUM_LEN;
-	gfh->file_info.jump_offset = sizeof(*gfh);
+	gfh->file_info.hdr_size = cpu_to_le32(sizeof(*gfh));
+	gfh->file_info.sig_size = cpu_to_le32(SHA256_SUM_LEN);
+	gfh->file_info.jump_offset = cpu_to_le32(sizeof(*gfh));
 	gfh->file_info.processed = cpu_to_le32(1);
 
 	/* GFH_BL_INFO header */
diff --git a/tools/mtk_nand_headers.c b/tools/mtk_nand_headers.c
index 2fa91e7a..0c95e9cf 100644
--- a/tools/mtk_nand_headers.c
+++ b/tools/mtk_nand_headers.c
@@ -552,8 +552,8 @@ static int mtk_nand_header_hsm_info(const void *ptr,
 {
 	union hsm_nand_boot_header *nh = (union hsm_nand_boot_header *)ptr;
 
-	info->page_size = le16_to_cpu(nh->page_size);
-	info->spare_size = le16_to_cpu(nh->spare_size);
+	info->page_size = le32_to_cpu(nh->page_size);
+	info->spare_size = le32_to_cpu(nh->spare_size);
 	info->gfh_offset = info->page_size;
 	info->snfi = true;
 
@@ -565,8 +565,8 @@ static int mtk_nand_header_spim_info(const void *ptr,
 {
 	union spim_nand_boot_header *nh = (union spim_nand_boot_header *)ptr;
 
-	info->page_size = le16_to_cpu(nh->page_size);
-	info->spare_size = le16_to_cpu(nh->spare_size);
+	info->page_size = le32_to_cpu(nh->page_size);
+	info->spare_size = le32_to_cpu(nh->spare_size);
 	info->gfh_offset = info->page_size;
 	info->snfi = false;
 
@@ -645,6 +645,7 @@ static uint32_t mtk_nand_header_put_spim(const struct nand_header_type *hdr_nand
 	memcpy(ptr, hdr_nand->spim, sizeof(*hdr_nand->spim));
 
 	crc = crc16(ptr, 0x4e);
+	crc = cpu_to_le16(crc);
 	memcpy(ptr + 0x4e, &crc, sizeof(uint16_t));
 
 	return 0;

base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
-- 
2.56.1

