Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D97606A321
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 15:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qF+dgrxC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niIKhuvm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21C3C405C4;
	Sat, 26 Dec 2026 15:22:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J19DniNEImap; Sat, 26 Dec 2026 15:22:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BF1FE405D1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798298577;
	b=so6fmNyBPCmudmX94doXWP/s+BrmPGMRtooaHNGkWIGLhzZnOD9pbvJXgACgJTNqrrGh
	 GDFa5hENHIORgjLs0Akj6FT0+0ghp1fRYbWBKR1X44QHDoFTJ7pf3JnpjIvzi+ovayl8w
	 mQFg6Lzv4gONt1qpiIgM7PaCcK9fiyWXDddvbo6i16C6oAaWkmux7mjpIJb33Ez96Apiz
	 5k7YqnBrsF+smtrgHYoybTeIwevzfniOr6FefKn8Xw8CEVgqmrPw+Wy1ZJDgEdAwHKAbp
	 dZAKvd+6PuGstniMF2A4FQ68zZFIi/eOWfmn46rBv4Cqm8bgCvonAb8utQo66HgNIOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798298577;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=MoJhHjz5aeRSubKBN+MpSm8eEJbh3+hqG6TEYfYlKFQ=;
	b=TEiwknWHgejEb55oFSrw1XWhTpgybDE0bVAqg1OJ5Ejc6x0w2BccJCpJ5eslAXixWBvI
	 h1IYo7rVQeQAVmw+sl1ZM/IYBPv3Hll54QBHHOwtaH6vHEc35YbdNMNysS9MeSy1AuncC
	 1knixn3BTTpR/irtcmKAcetuSLTp5N/7ea2EASIu5Q5ApZmdpAzeipHilIyfaQxPlWQMv
	 Y6nakFi/CwjrYrTDJMzXphOUiuclEV1gmTDxQprJ+rVtfHVkeusZKmhIP1Rez3BkHwuJv
	 MbDcRHMX8QPxyhYCPHIEfHock2ZbHu+HLMNl6Jj5JosDTCszAUuJmWtkBttvHaynMoA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798298577;
	bh=MoJhHjz5aeRSubKBN+MpSm8eEJbh3+hqG6TEYfYlKFQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=qF+dgrxCloh6HjrVcrACiKgCxPEH48dk+tswGJn5y9aQjbjouqI29KokPbn6JcurL
	 plRhGIQz3bWQrnYsNK59oCneVx9Pl2kxCUFNKmdy/kHh7yRGDoL28GaLR+VIcJBV3d
	 44rjmweU2IMIY6oIpxhAzfolFp0Ywy0GXDcl2fRRJRBzvKTy0gyB/QrBBALIeVFfxU
	 b+SJwbdQSadbCDS2+ff8QNG1nSK2poqG3qMXtISNT0N07LPz+82xa8uH13F0nDnPlI
	 RPNDOZhQMyGV/myVRenkZxK287SBB7MX1ejjjmYRxTpyDmnkYtRjBH0M7ZoyMtQrlH
	 MbEnbTu6oxFqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF1FE405D1;
	Sat, 26 Dec 2026 15:22:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F18E266
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4534480C77
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cMf81FGAeRMx for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 23:24:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6488480C80
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+ricardo.pardini.net@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=niIKhuvm
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6488480C80
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5807A60D46;
 Fri, 25 Dec 2026 23:24:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5B4611F000DD;
 Fri, 25 Dec 2026 23:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241079;
 bh=MoJhHjz5aeRSubKBN+MpSm8eEJbh3+hqG6TEYfYlKFQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=niIKhuvmaIztgbC9nBdL4mG0Iv+M+zquuCj+7UZiN9+GtluGwEuO/p8TzFLJrHKzR
 aLEjGCP67JamM0Vp6QUz63K8MvrBjHKXq8mzjmwjCB7Z8ZecVAPZMFcMpXiwgnLNtQ
 U+jP9yI+zLyJbKmQ/ijSh0StifIHmuZpKrbESiSJ+0e1PVhgx98BW9w8179vJBW0+c
 zQ0ulSLrs9hA5NESIcWyWVIdv29wv2GwJ45lPBr7z6qNYnucr4ur1PORyJ6Jz51H0m
 tCaUg/WQy7v5Edwrm+vR4Smby40RygF3rQuEA4ZEAW9tjuDUuX/vBkbFGTs4VED+j7
 vMY+kpdVHoyXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E06B057AB8;
 Fri, 25 Dec 2026 23:24:37 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sat, 26 Dec 2026 00:24:35 +0100
Subject: [PATCH RFC 4/6] rockchip: boot_mode: Add opt-in SARADC download
 key
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-rockchip-download-key-v1-4-8820397a9455@pardini.net>
References: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
In-Reply-To: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Quentin Schulz <u-boot@0leil.net>, Ricardo Pardini <ricardo@pardini.net>, 
 Jonas Karlman <jonas@kwiboo.se>, Johan Jonker <jbx6244@gmail.com>, 
 Tianling Shen <cnsztl@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5699;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=/rmEG8wV7vhLMkF35g2sV3mcuKeaNJDFLc6uDTa9fkM=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrLvsy3TC/ESewVt6gDd/5fITdLJ5ovKhp3BET9
 myUCynVIQuJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCay77MgAKCRA7Xj/jnsft
 6afxB/4lMUlOaGa7DXDAHODl9KBHSnmzu+KR4zuSfxsKyJv0fQgh5wSNP74XGDjZ7rPsRdWeUDR
 s2gnY990I9lSqjfcGGWJm8kKQdBneX+g90WNxsLHRw5c4obaoqqcN18c/fE3XyGvU4lzip/HaP9
 XxhsVMke6I8ooUJ6emSf6gsILJvQHYh+gteOBzQBv7yWGIQGgSW7SaPAU9OmIrZhHFcgyYF4bc6
 qJ84MDFBCqV3ojZDkW9zgiqF/zspd34r5gcBm+gm8EMuaZR/BglI9dOR71Qn6umpJnk35iHU5QL
 px7XLXgVOakxDOcFIJkxOgF90a3VAgYEu0lswwW6q4Ya4xsl
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 26 Dec 2026 15:22:53 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: ricardo@pardini.net
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

rockchip_dnl_key_pressed() reads channel 1 of an ADC device whose name
starts with "saradc" and treats a raw value of 0-30 as pressed.

Two things keep this from working on newer SoCs:

- The SARADC node is named "adc@..." in newer device trees, so no
  device is found and the key is silently ignored.
- KEY_DOWN_MAX_VAL was written for a 10-bit SARADC (about 3% of full
  scale). The SARADC is 10-bit on e.g. RK3399, RK3568, RK3528 and
  RK3562, but 12-bit on RK3576 and RK3588 and 13-bit on RV1126B and
  RK3538, so a pressed key reads well above 30 there. With the key
  pressed:

    Mekotronics R58X-Pro (RK3588, 12-bit): 42 (4088 released)
    Mekotronics R35 (RK3539, 13-bit):      91 (8190 released)

Simply matching any Rockchip SARADC would start sampling channel 1 on
boards where it was never read before, and channel 1 is not a key on
every board. So keep the existing behavior as the default, and add an
opt-in instead:

- ROCKCHIP_RECOVERY_ADC: find the SARADC by driver, read
  ROCKCHIP_RECOVERY_ADC_CHANNEL (default 1).
- ROCKCHIP_RECOVERY_ADC_MAX_MV: pressed if the channel reads at most
  this many mV; the default 0 scales KEY_DOWN_MAX_VAL to the resolution
  of the SARADC instead (0-30 for 10-bit, 0-120 for 12-bit, 0-240 for
  13-bit).

With ROCKCHIP_RECOVERY_ADC, the reading and the pressed range are
printed on every boot, so a key that is not detected is easy to debug:

  download key: adc@fec10000 channel 1 = 4088 (pressed if 0-120)

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 arch/arm/mach-rockchip/Kconfig     | 28 ++++++++++++++++
 arch/arm/mach-rockchip/boot_mode.c | 65 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 92 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-rockchip/Kconfig b/arch/arm/mach-rockchip/Kconfig
index 13b53fdac2a..25a59f45be9 100644
--- a/arch/arm/mach-rockchip/Kconfig
+++ b/arch/arm/mach-rockchip/Kconfig
@@ -695,6 +695,34 @@ config ROCKCHIP_RECOVERY_ACTION_ARGS
 	  The "<devtype> <dev>" arguments passed to ums or rockusb by the
 	  ums and rockusb recovery actions, e.g. "mmc 0".
 
+config ROCKCHIP_RECOVERY_ADC
+	bool "Read the download key from a configurable SARADC channel"
+	depends on ADC && SARADC_ROCKCHIP
+	help
+	  Read the download key from the Rockchip SARADC channel set in
+	  ROCKCHIP_RECOVERY_ADC_CHANNEL, with a threshold that works for
+	  any SARADC resolution (10, 12 or 13 bits).
+
+	  When disabled, the download key is read as before: only from an
+	  ADC device named "saradc*", channel 1, pressed if the raw value
+	  is 0-30.
+
+config ROCKCHIP_RECOVERY_ADC_CHANNEL
+	int "SARADC channel of the download key"
+	depends on ROCKCHIP_RECOVERY_ADC
+	default 1
+
+config ROCKCHIP_RECOVERY_ADC_MAX_MV
+	int "Highest SARADC voltage (mV) for a pressed download key"
+	depends on ROCKCHIP_RECOVERY_ADC
+	default 0
+	help
+	  The download key is pressed when the channel reads at most this
+	  many mV. This needs the SARADC reference voltage (vref-supply or
+	  vdd-microvolts in the device tree). 0 uses 30/1024 of the full
+	  scale instead (raw 0-30 on a 10-bit SARADC, 0-120 on 12-bit,
+	  0-240 on 13-bit), which needs no reference voltage.
+
 config ROCKCHIP_RK8XX_DISABLE_BOOT_ON_POWERON
 	bool "Disable device boot on power plug-in"
 	depends on PMIC_RK8XX
diff --git a/arch/arm/mach-rockchip/boot_mode.c b/arch/arm/mach-rockchip/boot_mode.c
index 60e11ec0863..4b53b1ebf69 100644
--- a/arch/arm/mach-rockchip/boot_mode.c
+++ b/arch/arm/mach-rockchip/boot_mode.c
@@ -51,9 +51,72 @@ static void rockchip_reset_to_dnl_mode(void)
 #define KEY_DOWN_MIN_VAL	0
 #define KEY_DOWN_MAX_VAL	30
 
+#if CONFIG_IS_ENABLED(ROCKCHIP_RECOVERY_ADC)
+/*
+ * KEY_DOWN_MAX_VAL was written for a 10-bit SARADC. Newer SARADCs have a
+ * 12-bit (e.g. RK3576, RK3588) or 13-bit (e.g. RV1126B, RK3538) resolution,
+ * so scale it to the resolution of the device, or use a voltage threshold.
+ */
+static int rockchip_dnl_key_adc_pressed(void)
+{
+	const int channel = CONFIG_ROCKCHIP_RECOVERY_ADC_CHANNEL;
+	const int max_mv = CONFIG_ROCKCHIP_RECOVERY_ADC_MAX_MV;
+	unsigned int val, mask, max;
+	struct udevice *dev;
+	struct uclass *uc;
+	int ret, uv;
+
+	ret = uclass_get(UCLASS_ADC, &uc);
+	if (ret)
+		return false;
+
+	ret = -ENODEV;
+	uclass_foreach_dev(dev, uc) {
+		if (!strcmp(dev->driver->name, "rockchip_saradc")) {
+			ret = adc_channel_single_shot(dev->name, channel, &val);
+			break;
+		}
+	}
+
+	if (ret == -ENODEV) {
+		pr_warn("%s: no saradc device found\n", __func__);
+		return false;
+	} else if (ret) {
+		pr_err("%s: %s channel %d read failed: %d\n", __func__,
+		       dev->name, channel, ret);
+		return false;
+	}
+
+	if (max_mv > 0) {
+		ret = adc_raw_to_uV(dev, val, &uv);
+		if (ret) {
+			pr_err("%s: %s: no reference voltage: %d\n", __func__,
+			       dev->name, ret);
+			return false;
+		}
+
+		printf("download key: %s channel %d = %d mV (pressed if <= %d mV)\n",
+		       dev->name, channel, uv / 1000, max_mv);
+
+		return uv <= max_mv * 1000;
+	}
+
+	max = KEY_DOWN_MAX_VAL;
+	if (!adc_data_mask(dev, &mask) && mask > 0x3ff)
+		max = KEY_DOWN_MAX_VAL * (mask + 1) / 1024;
+
+	printf("download key: %s channel %d = %u (pressed if %u-%u)\n",
+	       dev->name, channel, val, KEY_DOWN_MIN_VAL, max);
+
+	return val <= max;
+}
+#endif
+
 __weak int rockchip_dnl_key_pressed(void)
 {
-#if CONFIG_IS_ENABLED(ADC)
+#if CONFIG_IS_ENABLED(ROCKCHIP_RECOVERY_ADC)
+	return rockchip_dnl_key_adc_pressed();
+#elif CONFIG_IS_ENABLED(ADC)
 	unsigned int val;
 	struct udevice *dev;
 	struct uclass *uc;

-- 
2.56.1


