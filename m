Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40921606A68B
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 18:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OG7xoWvq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPhlL2V1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC66D40583;
	Mon, 21 Dec 2026 18:54:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id reTanPQ3uRld; Mon, 21 Dec 2026 18:54:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2C3EB4058C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797879290;
	b=npPgVOeYeFpK81O59BNsB1GYFfUdUjGXJexanXzDG7A6LZCUxwIPzGnqEyYPzOgwZ/iE
	 AKGegE+qtHxOH1Bfags4sJMigk//+z78rEkJ4HlI17nYQYaVEsDdp3gjEIibHpF9DThEq
	 k8m3p0LwM/p2VQXZGrlUHILjV70MsquCeM+GQCN/OhdIBcksbO0W8eeXKnlE0xYGtYoRl
	 ofHfP6b5SNBmLkOSapK2srxBcd2iy866ttTelFYPfsbRz3gghmWXUkg0T0SaeLs6xUexe
	 psyX2t8e2PwT4bAjj5NHWYq6PMAxMIGXP1yVfxdkVapXGK8kd5tmi8rJ2QusHPIgdWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797879290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=GDEaVPxH2WAll0SSYtEgAr99imR/XfFCT/RR70kUjpI=;
	b=CBNw+vqU4aa/zoJo2gW6iKWTxcaBJooZKKysBPN4mzDWmhmeWjdqlQDWjCutz6Xm/RDN
	 XS3/Mo5jN/jJWQcqWm0nXK7xZ37PXml4ikODM1ioxpGbUoYVc0UPveH2JoZmIZsZhxpXg
	 pwngV1tNR1k6Y7LeiHnPNEypkoTd9Rs8XBAMGJWKRgfvdbI6F7Pw+x1dxX+biEjIDdzIn
	 ahkkyIe7H00KtgoNT1HMxGBe/oJ7Jk1KiKTJkSVWjJ76MBMsezpRrll/dhtk8DdpUucK8
	 Hokxxe9Fmjj2nWSC5BhbV2TEP6GxTzH8e2jlrOvdwa+/+K9BFt29Xkim9NAU5uDoNcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797879290;
	bh=GDEaVPxH2WAll0SSYtEgAr99imR/XfFCT/RR70kUjpI=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=OG7xoWvqk69IpSKMn0ibx7zRHRTfluh+d080CF33x+gB3fzlacotEElm5M+N+tBax
	 5JNpUqdH7SL9mdZJcTCYMQwjxYle18sdQxLhmcAtsHSHyvEo2E28xt+TvmrZQtva+x
	 F3UKkaG+ERiAwRpHErONoaLQMt3ybwaxeOHJPkUAsG/Y3O1li97CdcZjD6yv+T4h95
	 egwN6l3Q79COwXOZFBOK5cnfnBkRXffzUp9eiL2WyhgBV5tx8J+fKFER5oJQVSv3VV
	 LWXXbPrY8E8NAE/OL1cTUWiezcVV6LCimDvkkGnaob55xrSjwPdJK4tLcqCyKrllVy
	 2epNvFFQueY6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C3EB4058C;
	Mon, 21 Dec 2026 18:54:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 517492A8
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:54:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4338780D5E
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:54:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QNEA-0P-vna8 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 18:54:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1439080C6F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=QPhlL2V1
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1439080C6F
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:54:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2F8A04486F;
 Mon, 21 Dec 2026 18:54:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2D3031F000D9;
 Mon, 21 Dec 2026 18:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797879285;
 bh=GDEaVPxH2WAll0SSYtEgAr99imR/XfFCT/RR70kUjpI=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=QPhlL2V1T9+M9m6A6CL+DO92xW5iVTUIMnmJtf0Yw/ofnurxQVxAcN7/0uMbR8WCY
 wcuNW2iTKVpih7mJyGy/twibJl4+jtdpUw6345vPHNfA7DOr3zcL7sBcjf0FveL5Ua
 iS/cmjBFdP354b7gWq0aVa777cmSbbr6n/PyWwEyHaO3J2JiyOocTIzcIXKj2+B1lo
 G//W0m7BX13yF+YXOOXvOFlwZZB+yFT7B7dbsWHyKqmsJ54XoUkTuEetUTvutApsBv
 ML9WRUVksNSlaCmd6ZjSlcxYzVxrFQx71sQxWcVXGro2kIkwaHAziXpMMbnz1hjBtB
 sN7aHj62oaGAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B3E0256401;
 Mon, 21 Dec 2026 18:54:43 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 21 Dec 2026 18:54:41 +0000
Subject: [PATCH v4] spi: sf: Probe a flash at the requested speed and mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-spi-probe-speed-v4-1-3647dfdfba49@iav.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNQQqDMBAF0KtI1k1JJhpNV71H6cKYSR0oKkkJL
 eLdG10IpZTu5n94f2YWMRBGdipmFjBRpHHIoTwUrOvb4YacXM4MBGhhlOBxIj6F0WK+EB2XGpp
 ONyVqKFlWU0BPz23xcs25p/gYw2t7kOTa/t5KkkvuvWnRerTOmzO16XhPbB1KsGMpoP7GkDF4q
 J2zuhXKfmD1B6uMlUJR6RqEgWrHy7K8AdZYZN0lAQAA
X-Change-ID: 20260930-spi-probe-speed-1628c684e624
To: Tom Rini <trini@konsulko.com>, Vignesh R <vigneshr@ti.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Simon Glass <sjg@chromium.org>, Marek Vasut <marek.vasut@mailbox.org>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Nia Su <nia.su@sifive.com>, 
 Peng Fan <peng.fan@nxp.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Cole Munz <Munzzyy1@proton.me>, Boon Khai Ng <boon.khai.ng@altera.com>, 
 Daniel Golle <daniel@makrotopia.org>, 
 =?utf-8?q?Jo=C3=A3o_Loureiro?= <joaofl@gmail.com>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=13459; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=eeBxLp6lrJCZNwQ+vyHaiq1QimTpFoi3YQndPsEXW/o=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmapZ+059+/Y3U1smFLRuOnLe926gd/u7/a7G7Q7eu32
 V0K509e1VHKwiDGxSArpsgy4ZDGrYwlV//6e5g/gJnDygQyhIGLUwAmIqrN8D+mVLmwS009sPSL
 zoUJ00zF4vY/PFZ360jmo+oFW7rFOR0Y/kpsB4qt4r8olPip99SWs4/bubsy/8ul/W/Zx+rRkKH
 HAgA=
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

'sf probe <bus>:<cs> <speed> [<mode>]' ignores the speed and the mode
for a flash that has a device tree node: the probe, and with it the
JEDEC ID read, runs at spi-max-frequency and in the device tree mode.
The requested values reach the controller only after the probe, through
spi_set_speed_mode(), while slave->max_hz and slave->mode keep the
device tree values. Without a mode, sf probe passes
CONFIG_SF_DEFAULT_MODE, so after the probe the controller runs in that
mode rather than in the device tree one. A mode given once also stays
in the controller for later probes without one, since the bus still
caches the device tree mode and the bus claim does not reprogram it.

On ROCK Pi 4A the device tree sets spi-max-frequency = <108000000> and
the flash does not answer at the resulting clock, at any requested
speed:

  => sf probe 1:0 1000000
  jedec_spi_nor flash@0: unrecognized JEDEC id bytes: ff, ff, ff

Add _spi_get_bus_and_cs_at() to the SPI uclass. It probes a slave that
has platform data with the requested speed and mode and restores the
platform data right after the probe, so the slave keeps the requested
values and the platform data stays as the device tree set it. With
dt_mode it keeps the device tree mode. Add spi_flash_probe_at() on top
of it and use it in sf probe with an explicit speed; without a mode
argument the device tree mode stays. A speed above spi-max-frequency is
honoured, as it already is after the probe. The other callers of
spi_flash_probe() and _spi_get_bus_and_cs() do not change.

With this change:

  => sf probe 1:0 1000000
  SF: Detected xt25f32 with page size 256 Bytes, erase size 4 KiB, total 4 MiB

Add a sandbox test for it.

Signed-off-by: Igor Velkov <iav@iav.lv>
Reviewed-by: Simon Glass <sjg@chromium.org>
---
Tested in sandbox (the new test fails at slave->max_hz without the
change, and at the controller mode with v2) and, with v3, on ROCK Pi 4A
with U-Boot proper chainloaded: sf probe 1:0 at 1 and 10 MHz detects
the flash, without a speed it reads ff ff ff at the DT 108 MHz, modes 0
and 3 detect it, modes 1 and 2 read ff ff ff. With v2, modes 1 and 2
detect it, and the next 'sf probe 1:0 1000000' reads ff ff ff.
---
Changes in v4:
- Rebase on next (conflict in test/dm/sf.c), no code change
- Add the SPI-NOR maintainers, missing in v3
- Link to v3: https://lore.kernel.org/r/20261027-spi-probe-speed-v3-1-33e056720925@iav.lv

Changes in v3:
- Move the override into _spi_get_bus_and_cs_at() in the SPI uclass,
  with spi_flash_probe_at() for sf probe, so the command does not touch
  the platform data (Simon)
- Probe in the requested mode too: in v2 it reached the controller only
  after the probe, and slave->mode kept the DT mode (Simon)
- Without a mode, keep the DT mode after the probe as well, instead of
  switching to SF_DEFAULT_MODE
- Test the controller mode and plat->mode as well
- Link to v2: https://lore.kernel.org/r/20261027-spi-probe-speed-v2-1-2f27ddb6a03b@iav.lv

Changes in v2:
- Move the override from _spi_get_bus_and_cs() to sf probe, so only an
  explicit speed from the shell changes; other callers keep probing at
  the DT speed (Simon)
- Override only max_hz and keep the DT mode (Simon)
- Test through sf probe on spi.bin@1 (spi-cpol, spi-cpha) that
  plat->max_hz and the DT mode bits survive (Simon)
- Drop the wrong v1 claim that the next bus claim returns to the DT speed
- Leave the post-probe spi_set_speed_mode() from e2e95e5e2542 as is:
  SF_DEFAULT_SPEED takes effect there, and 117 of 153 SPL_SPI_LOAD
  defconfigs set it
- Link to v1: https://lore.kernel.org/r/20260930-spi-probe-speed-v1-1-ff9aebfebdf9@iav.lv
---
 cmd/sf.c                    |  2 +-
 drivers/mtd/spi/sf-uclass.c | 33 +++++++++++++++++++++++++++++----
 drivers/spi/spi-uclass.c    | 41 ++++++++++++++++++++++++++++++++++++++---
 include/spi.h               | 23 +++++++++++++++++++++++
 include/spi_flash.h         | 18 ++++++++++++++++++
 test/dm/sf.c                | 42 ++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 151 insertions(+), 8 deletions(-)

diff --git a/cmd/sf.c b/cmd/sf.c
index ec9ebde2aaf..fb5b9627444 100644
--- a/cmd/sf.c
+++ b/cmd/sf.c
@@ -146,7 +146,7 @@ static int do_spi_flash_probe(int argc, char *const argv[])
 			}
 		}
 	} else {
-		flash = spi_flash_probe(bus, cs, speed, mode);
+		flash = spi_flash_probe_at(bus, cs, speed, mode, argc < 4);
 	}
 
 	if (!flash) {
diff --git a/drivers/mtd/spi/sf-uclass.c b/drivers/mtd/spi/sf-uclass.c
index a9db5296b2d..7b487b8aff8 100644
--- a/drivers/mtd/spi/sf-uclass.c
+++ b/drivers/mtd/spi/sf-uclass.c
@@ -44,12 +44,16 @@ int spl_flash_get_sw_write_prot(struct udevice *dev)
  * TODO(sjg@chromium.org): This is an old-style function. We should remove
  * it when all SPI flash drivers use dm
  */
-struct spi_flash *spi_flash_probe(unsigned int busnum, unsigned int cs,
-				  unsigned int max_hz, unsigned int spi_mode)
+static struct spi_flash *spi_flash_probe_common(unsigned int busnum,
+						unsigned int cs,
+						unsigned int max_hz,
+						unsigned int spi_mode, bool at,
+						bool dt_mode)
 {
 	struct spi_slave *slave;
 	struct udevice *bus;
 	char *str;
+	int ret;
 
 #if defined(CONFIG_XPL_BUILD) && CONFIG_IS_ENABLED(USE_TINY_PRINTF)
 	str = "spi_flash";
@@ -60,13 +64,34 @@ struct spi_flash *spi_flash_probe(unsigned int busnum, unsigned int cs,
 	str = strdup(name);
 #endif
 
-	if (_spi_get_bus_and_cs(busnum, cs, max_hz, spi_mode,
-				"jedec_spi_nor", str, &bus, &slave))
+	if (at)
+		ret = _spi_get_bus_and_cs_at(busnum, cs, max_hz, spi_mode,
+					     dt_mode, "jedec_spi_nor", str,
+					     &bus, &slave);
+	else
+		ret = _spi_get_bus_and_cs(busnum, cs, max_hz, spi_mode,
+					  "jedec_spi_nor", str, &bus, &slave);
+	if (ret)
 		return NULL;
 
 	return dev_get_uclass_priv(slave->dev);
 }
 
+struct spi_flash *spi_flash_probe(unsigned int busnum, unsigned int cs,
+				  unsigned int max_hz, unsigned int spi_mode)
+{
+	return spi_flash_probe_common(busnum, cs, max_hz, spi_mode, false,
+				      false);
+}
+
+struct spi_flash *spi_flash_probe_at(unsigned int busnum, unsigned int cs,
+				     unsigned int max_hz,
+				     unsigned int spi_mode, bool dt_mode)
+{
+	return spi_flash_probe_common(busnum, cs, max_hz, spi_mode, true,
+				      dt_mode);
+}
+
 int spi_flash_probe_bus_cs(unsigned int busnum, unsigned int cs,
 			   struct udevice **devp)
 {
diff --git a/drivers/spi/spi-uclass.c b/drivers/spi/spi-uclass.c
index dd1843ffac1..b8f8e021019 100644
--- a/drivers/spi/spi-uclass.c
+++ b/drivers/spi/spi-uclass.c
@@ -476,9 +476,11 @@ err:
 	return ret;
 }
 
-int _spi_get_bus_and_cs(int busnum, int cs, int speed, int mode,
-			const char *drv_name, const char *dev_name,
-			struct udevice **busp, struct spi_slave **devp)
+static int spi_get_bus_and_cs_common(int busnum, int cs, int speed, int mode,
+				     bool at, bool dt_mode,
+				     const char *drv_name, const char *dev_name,
+				     struct udevice **busp,
+				     struct spi_slave **devp)
 {
 	struct udevice *bus, *dev;
 	struct dm_spi_slave_plat *plat;
@@ -529,12 +531,28 @@ int _spi_get_bus_and_cs(int busnum, int cs, int speed, int mode,
 		return ret;
 	} else if (dev) {
 		plat = dev_get_parent_plat(dev);
+		if (at && dt_mode)
+			mode = plat->mode;
 	}
 
 	if (!device_active(dev)) {
+		bool override = at && !created;
+		uint saved_max_hz = 0, saved_mode = 0;
 		struct spi_slave *slave;
 
+		/* A flash reads its ID in the probe: probe at the requested values */
+		if (override) {
+			saved_max_hz = plat->max_hz;
+			saved_mode = plat->mode;
+			if (speed)
+				plat->max_hz = speed;
+			plat->mode = mode;
+		}
 		ret = device_probe(dev);
+		if (override) {
+			plat->max_hz = saved_max_hz;
+			plat->mode = saved_mode;
+		}
 		if (ret)
 			goto err;
 		slave = dev_get_parent_priv(dev);
@@ -588,6 +606,23 @@ err:
 	return ret;
 }
 
+int _spi_get_bus_and_cs(int busnum, int cs, int speed, int mode,
+			const char *drv_name, const char *dev_name,
+			struct udevice **busp, struct spi_slave **devp)
+{
+	return spi_get_bus_and_cs_common(busnum, cs, speed, mode, false, false,
+					 drv_name, dev_name, busp, devp);
+}
+
+int _spi_get_bus_and_cs_at(int busnum, int cs, int speed, int mode,
+			   bool dt_mode, const char *drv_name,
+			   const char *dev_name, struct udevice **busp,
+			   struct spi_slave **devp)
+{
+	return spi_get_bus_and_cs_common(busnum, cs, speed, mode, true, dt_mode,
+					 drv_name, dev_name, busp, devp);
+}
+
 /* Compatibility function - to be removed */
 struct spi_slave *spi_setup_slave(unsigned int busnum, unsigned int cs,
 				  unsigned int speed, unsigned int mode)
diff --git a/include/spi.h b/include/spi.h
index f477763bdc6..698ca8c8358 100644
--- a/include/spi.h
+++ b/include/spi.h
@@ -644,6 +644,29 @@ int _spi_get_bus_and_cs(int busnum, int cs, int speed, int mode,
 			const char *drv_name, const char *dev_name,
 			struct udevice **busp, struct spi_slave **devp);
 
+/**
+ * _spi_get_bus_and_cs_at() - Find and activate a slave at the requested speed
+ *
+ * As _spi_get_bus_and_cs(), but a slave that is not active and has plat
+ * (from the device tree) is probed with the requested speed and mode instead,
+ * and keeps them after the probe. Its plat is left unchanged.
+ *
+ * @busnum:	SPI bus number
+ * @cs:		Chip select to look for
+ * @speed:	SPI speed to use for this slave, or 0 for the plat value
+ * @mode:	SPI mode to use for this slave
+ * @dt_mode:	Use the plat mode of a slave that has plat, rather than @mode
+ * @drv_name:	Name of driver to attach to this chip select
+ * @dev_name:	Name of the new device thus created
+ * @busp:	Returns bus device
+ * @devp:	Return slave device
+ * Return: 0 if found, -ve on error
+ */
+int _spi_get_bus_and_cs_at(int busnum, int cs, int speed, int mode,
+			   bool dt_mode, const char *drv_name,
+			   const char *dev_name, struct udevice **busp,
+			   struct spi_slave **devp);
+
 /**
  * spi_chip_select() - Get the chip select for a slave
  *
diff --git a/include/spi_flash.h b/include/spi_flash.h
index 2e703e85250..1109df01700 100644
--- a/include/spi_flash.h
+++ b/include/spi_flash.h
@@ -108,6 +108,24 @@ int spi_flash_probe_bus_cs(unsigned int busnum, unsigned int cs,
 struct spi_flash *spi_flash_probe(unsigned int bus, unsigned int cs,
 				  unsigned int max_hz, unsigned int spi_mode);
 
+/**
+ * spi_flash_probe_at() - Probe a flash at the requested speed and mode
+ *
+ * As spi_flash_probe(), but a flash with a device tree node reads its ID
+ * and runs at @max_hz and @spi_mode instead of the device tree values.
+ *
+ * @bus:	SPI bus number
+ * @cs:		Chip select
+ * @max_hz:	SPI speed, or 0 for the device tree value
+ * @spi_mode:	SPI mode
+ * @dt_mode:	Use the device tree mode of a flash that has a node, rather
+ *		than @spi_mode
+ * Return: the flash, or NULL on error
+ */
+struct spi_flash *spi_flash_probe_at(unsigned int bus, unsigned int cs,
+				     unsigned int max_hz,
+				     unsigned int spi_mode, bool dt_mode);
+
 /* Compatibility function - this is the old U-Boot API */
 static inline void spi_flash_free(struct spi_flash *flash)
 {
diff --git a/test/dm/sf.c b/test/dm/sf.c
index 5c3a02d6f79..4e2de72b252 100644
--- a/test/dm/sf.c
+++ b/test/dm/sf.c
@@ -138,3 +138,45 @@ static int dm_test_spi_flash_reprobe_blk(struct unit_test_state *uts)
 	return 0;
 }
 DM_TEST(dm_test_spi_flash_reprobe_blk, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+/* Test that 'sf probe' with a speed and mode probes a DT flash with them */
+static int dm_test_spi_flash_probe_speed(struct unit_test_state *uts)
+{
+	struct dm_spi_slave_plat *plat;
+	struct spi_slave *slave;
+	struct udevice *bus, *dev;
+
+	/* spi.bin@1 has spi-max-frequency = <50000000>, spi-cpol and spi-cpha */
+	ut_assertok(run_command("host save hostfs - 0 spi.bin 200000", 0));
+
+	/* Without a mode, the DT mode stays */
+	ut_assertok(run_command("sf probe 0:1 1000000", 0));
+	ut_assertok(spi_find_bus_and_cs(0, 1, &bus, &dev));
+	slave = dev_get_parent_priv(dev);
+	ut_asserteq(1000000, slave->max_hz);
+	ut_asserteq(SPI_CPOL | SPI_CPHA, slave->mode);
+	ut_asserteq(1000000, sandbox_spi_get_speed(bus));
+	ut_asserteq(SPI_CPOL | SPI_CPHA, sandbox_spi_get_mode(bus));
+
+	ut_assertok(run_command("sf probe 0:1 1000000 0", 0));
+	ut_assertok(spi_find_bus_and_cs(0, 1, &bus, &dev));
+	slave = dev_get_parent_priv(dev);
+	plat = dev_get_parent_plat(dev);
+	ut_asserteq(1000000, slave->max_hz);
+	ut_asserteq(0, slave->mode);
+	ut_asserteq(0, sandbox_spi_get_mode(bus));
+	ut_asserteq(50000000, plat->max_hz);
+	ut_asserteq(SPI_CPOL | SPI_CPHA, plat->mode);
+
+	/* Without a speed, the DT values apply again */
+	ut_assertok(run_command("sf probe 0:1", 0));
+	ut_assertok(spi_find_bus_and_cs(0, 1, &bus, &dev));
+	slave = dev_get_parent_priv(dev);
+	ut_asserteq(50000000, slave->max_hz);
+	ut_asserteq(SPI_CPOL | SPI_CPHA, slave->mode);
+
+	sandbox_sf_unbind_emul(state_get_current(), 0, 1);
+
+	return 0;
+}
+DM_TEST(dm_test_spi_flash_probe_speed, UTF_SCAN_PDATA | UTF_SCAN_FDT);

---
base-commit: b93210ed5f54bd80c4f42c451731613526beb517
change-id: 20260930-spi-probe-speed-1628c684e624

Best regards,
-- 
Igor Velkov <iav@iav.lv>


