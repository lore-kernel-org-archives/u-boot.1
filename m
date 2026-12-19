Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD587606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y9VqEHsZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJ4FYmlJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D7D660711;
	Sat, 19 Dec 2026 14:11:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mSI4w2Lld7ze; Sat, 19 Dec 2026 14:11:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6EF5360FAC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689478;
	b=J1X58URQq+L81xOhN8c8oVqYQFY/+fYCJXlGt4vN0Fp332hXKiq/lFuK3AAJNa9NPLAj
	 NMvFyVNDev6KE9NJPIUSyc9hrXfUUMUpSR1Ikpv5zg9HrE1YESAfcPkUci2CsVDpn8D46
	 YUQMHJT11JS2iTUVgp8FI0LpkGFDHX4TpVDSR+uBH1Z4KHdO4AOmGRYo6vcNWartedEV7
	 PPodgX0FPLg3Pc2+3cn/RZye1iFbMVGECoSprPXMxLcOPFDGEKkgX1IP5hy/2LOxv84E7
	 RdB2fdTS/asrXg3NkCpjpvHaqh/zuPWs8GdUrxGtYJKowMnkWOOat7Vsvo5sSnHSH5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689478;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=m44RrqX7OTPRemGrDotcIE9QLf52+Y94pG5rgTnXeI0=;
	b=rO6k2WdGxFh4sZ2IJe7ifkCiZ12tyj+vAftMOn8Ek5MxCLpKyIU+NOiFiIEhle4Mmh1N
	 YCTY8kq9MlqIqrMZESV0xoLQAHT6IXXssdV8fNPeti601QdHlLtXj5To9OCJfbUKNGCEb
	 ACDlmk7va6P9U+jS46yH9ogkYHCTErIYP9B7d3ZjmNNI2nu5PrP3f47qwYicU5G6ec7i+
	 Wj96o2ZQmXFC2yqiLpFWNiLHSIE1p6SqRT3thZZvMydvWD5/SYESpEnXxxZ4sYLC+gPQD
	 V9PsrkmwqtSKOx4BU0rOxAtIK9oPuZrKVj4Y3gwNuXpSbZJGWJCpVwiSjCCFSnVgk5w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689478;
	bh=m44RrqX7OTPRemGrDotcIE9QLf52+Y94pG5rgTnXeI0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=y9VqEHsZPvqytlbfDIRWMOqThDYiSkLYdE/fwpB5Xv2zQyDynTYeihXmIRZU5jgGm
	 O4IqTgbl/zJyfLMCcuTo6PWCKE+wg6p6UYs8a7k66k7L3xaa2/dTtzAZZugK3FfWms
	 yOzEbS5ABRciEXLnB5UpWrk0ea318VWuCathhmLHRERvfnoig1JzAPMkEXCiCXlAic
	 0XHiDAEiwisjXYmjJf8+1BDVS+8Ric7+XQlYU7PTJjhkUXcKsY8vOBWI3GXFWw36m0
	 72fgmCOsVx82URR2bgJYAYL0TNnx54rF5+uqaBeOr/EjjH9NxMyub3PwQRuJDeziPP
	 D4oAUYiMqRP9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6EF5360FAC;
	Sat, 19 Dec 2026 14:11:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7813AC6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5DE8440068
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sJGai5N-F2qf for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9214D400E6
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=hJ4FYmlJ
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9214D400E6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CEEDA602CC;
 Sat, 19 Dec 2026 12:49:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B10A81F000DB;
 Sat, 19 Dec 2026 12:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797684564;
 bh=m44RrqX7OTPRemGrDotcIE9QLf52+Y94pG5rgTnXeI0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=hJ4FYmlJi8ZbB7nDliq2kXtNBL86L4MkwmqGSi6OcJKmwdCeWyeZ6tq7/DmKHhNHy
 MaTcPRhdjjbDycdZJklKiHQtbPVjc8fX/xijbQIZvq0Re3vsOBRcFj+3VDrRdkERAf
 sMpZHRYpYR0uueNj6E0MTy1gQbyhFiD0bv2mj9VsmrckL/zzufSEk2yaacOAxmGMDk
 OrK1qJxLAOy/x7csWRxeHc4FxYezCgmscZfxFHkXaRHUunp9hPBuGmsFPYBsQUSnph
 pifItC78SN4hMhvGqJCUAj38DRRFttaRWIQDgUax6dbaFu13CO6tbkDowogtbgnMe4
 /UOgOe8XiM0XQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 392CD558A8;
 Sat, 19 Dec 2026 12:49:23 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 13:49:06 +0100
Subject: [PATCH v2 2/4] video: make the alpha byte of 32-bit pixels
 configurable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-simplefb-a8r8g8b8-v2-2-6d209b8ae432@protonmail.com>
References: <20261219-b4-simplefb-a8r8g8b8-v2-0-6d209b8ae432@protonmail.com>
In-Reply-To: <20261219-b4-simplefb-a8r8g8b8-v2-0-6d209b8ae432@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Tom Rini <trini@konsulko.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Aelin Reidel <aelin@mainlining.org>, Luca Weiss <luca.weiss@fairphone.com>, 
 Simon Glass <sjg@chromium.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>, 
 Petr Pavlata <petr@acrux.cz>, Petr Hodina <petr.hodina@protonmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Casey Connolly <casey.connolly@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797684561; l=4918;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=XdIKe5YkAIQo2BwoCrXG87QDjB0Hj3ArAYu8JEvSGmw=;
 b=29A1G/5rnJLVMoTl+atChYGoIWB+LRnehkoEcBHxvReD/loqKhGGE/lza6gC8A9kcQNP5A+ow
 q76DuCk21LqDcnfVYCICmJeMcwkLbkPjU/P5Y4UGXJ25ONqXPpd+mD+
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 14:10:38 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

U-Boot leaves the spare byte of a 32-bit pixel zero. The X formats ignore
it but a simple-framebuffer node with format "a8r8g8b8" blends it as fully
transparent and the screen stays black.

Add CONFIG_VIDEO_ALPHA and write the value to that byte both for console
colours and when drawing bitmaps. It defaults to 0 so that existing boards
are not affected.

Boards which need opaque pixels set it to 0xff.

Sandbox defaults to 0xff. The bitmap tests compare the compressed
framebuffer so clear the alpha byte before compressing it to keep their
sizes independent of the value.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 drivers/video/Kconfig        | 12 ++++++++++++
 drivers/video/video-uclass.c |  4 +++-
 drivers/video/video_bmp.c    | 11 ++++++++---
 test/dm/video.c              | 28 +++++++++++++++++++++++-----
 4 files changed, 46 insertions(+), 9 deletions(-)

diff --git a/drivers/video/Kconfig b/drivers/video/Kconfig
index de0197b21cd..7fb3587cd87 100644
--- a/drivers/video/Kconfig
+++ b/drivers/video/Kconfig
@@ -1200,6 +1200,18 @@ config BMP_32BPP
 
 endif # VIDEO
 
+config VIDEO_ALPHA
+	hex "Value of the alpha byte in 32-bit pixels"
+	depends on VIDEO || SPL_VIDEO
+	range 0x0 0xff
+	default 0xff if SANDBOX
+	default 0x0
+	help
+	  Enable this to set the alpha channel value of a 32-bit pixel. The
+	  X formats ignore it. Set it to 0xff if the display hardware treats
+	  the byte as alpha. e.g. with a simple-framebuffer node which has
+	  format "a8r8g8b8".
+
 config SPL_VIDEO
 	bool "Enable driver model support for LCD/video in SPL"
 	depends on SPL_DM
diff --git a/drivers/video/video-uclass.c b/drivers/video/video-uclass.c
index 22183d00d97..8f8be483a65 100644
--- a/drivers/video/video-uclass.c
+++ b/drivers/video/video-uclass.c
@@ -355,7 +355,9 @@ u32 video_index_to_colour(struct video_priv *priv, enum colour_idx idx)
 				       (colours[idx].g << 16) |
 				       (colours[idx].b << 8) | 0xff;
 			default:
-				return (colours[idx].r << 16) |
+				/* the top byte is ignored by the X formats */
+				return ((u32)CONFIG_VIDEO_ALPHA << 24) |
+				       (colours[idx].r << 16) |
 				       (colours[idx].g <<  8) |
 				       (colours[idx].b <<  0);
 			}
diff --git a/drivers/video/video_bmp.c b/drivers/video/video_bmp.c
index c6710f898da..61944ba7611 100644
--- a/drivers/video/video_bmp.c
+++ b/drivers/video/video_bmp.c
@@ -88,7 +88,7 @@ static void write_pix8(u8 *fb, uint bpix, enum video_format eformat,
 			*fb++ = cte->blue;
 			*fb++ = cte->green;
 			*fb++ = cte->red;
-			*fb++ = 0;
+			*fb++ = CONFIG_VIDEO_ALPHA;
 		}
 	}
 }
@@ -423,7 +423,7 @@ int video_bmp_display(struct udevice *dev, ulong bmp_image, int x, int y,
 						*fb++ = *bmap++;
 						*fb++ = *bmap++;
 						*fb++ = *bmap++;
-						*fb++ = 0;
+						*fb++ = CONFIG_VIDEO_ALPHA;
 					}
 				}
 				fb -= priv->line_length + width * (bpix / 8);
@@ -461,7 +461,12 @@ int video_bmp_display(struct udevice *dev, ulong bmp_image, int x, int y,
 						*fb++ = *bmap++;
 						*fb++ = *bmap++;
 						*fb++ = *bmap++;
-						*fb++ = *bmap++;
+						/* 0 keeps the BMP's alpha */
+						if (CONFIG_VIDEO_ALPHA)
+							*fb++ = CONFIG_VIDEO_ALPHA;
+						else
+							*fb++ = *bmap;
+						bmap++;
 					}
 				}
 				fb -= priv->line_length + width * (bpix / 8);
diff --git a/test/dm/video.c b/test/dm/video.c
index cc854d0e042..d657a661f23 100644
--- a/test/dm/video.c
+++ b/test/dm/video.c
@@ -46,12 +46,25 @@ static int dm_test_video_base(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_video_base, UTF_SCAN_PDATA | UTF_SCAN_FDT);
 
+static void clear_alpha(struct video_priv *priv, void *buf)
+{
+	u32 *pix = buf;
+	int i;
+
+	if (priv->bpix != VIDEO_BPP32 || priv->format == VIDEO_RGBA8888 ||
+	    priv->format == VIDEO_X2R10G10B10)
+		return;
+
+	for (i = 0; i < priv->fb_size / sizeof(*pix); i++)
+		pix[i] &= 0x00ffffff;
+}
+
 int video_compress_fb(struct unit_test_state *uts, struct udevice *dev,
 		      bool use_copy)
 {
 	struct video_priv *priv = dev_get_uclass_priv(dev);
 	uint destlen;
-	void *dest;
+	void *dest, *src;
 	int ret;
 
 	if (!IS_ENABLED(CONFIG_VIDEO_COPY))
@@ -59,12 +72,17 @@ int video_compress_fb(struct unit_test_state *uts, struct udevice *dev,
 
 	destlen = priv->fb_size;
 	dest = malloc(priv->fb_size);
-	if (!dest)
+	src = malloc(priv->fb_size);
+	if (!dest || !src) {
+		free(src);
+		free(dest);
 		return -ENOMEM;
-	ret = BZ2_bzBuffToBuffCompress(dest, &destlen,
-				       use_copy ? priv->copy_fb : priv->fb,
-				       priv->fb_size,
+	}
+	memcpy(src, use_copy ? priv->copy_fb : priv->fb, priv->fb_size);
+	clear_alpha(priv, src);
+	ret = BZ2_bzBuffToBuffCompress(dest, &destlen, src, priv->fb_size,
 				       3, 0, 0);
+	free(src);
 	free(dest);
 	if (ret)
 		return ret;

-- 
2.56.1


