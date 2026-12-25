Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37346606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 15:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JZe2lUBm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckHilrmb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 04B2E60628;
	Sat, 26 Dec 2026 15:23:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vVWUWoLen2sx; Sat, 26 Dec 2026 15:23:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CF29260619
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798298587;
	b=UKyLpqIJzimKFjCppbjw1Fo6ebSR51dlINFl/LV9aGcMQ8z2Uyukr4jq0/knmer4Fac1
	 NCZ11YCyCAlEKd0hBFONDmferoztS5EsXm4RmT6snDgxFIIaqZioqLyvG3+nCEipqBmom
	 KeuCbpT2BvT7euZmk/OO7t+yvmN4cpdIc1QW+7aGxUFNdWz77DxCy7WFRampswR6xQxis
	 Cbe+d3sg3h7VdGKdFrB6AGx2OLj4d7IzldLw7bYdXcC7QYviCskdKV8nilTfkR2TSr50h
	 hTJMJwbOdKW/nskTdnBg87WHY0kesNbh3djutlHg5ODEELJDzcYvrBZGuAxLye93GcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798298587;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=v4VeU39QXJGg8gj6LWEGzJBfe8sUxJPTgYpPmKkTZII=;
	b=eVKH6A+AMpDJZuIhnYfo4ppjsXUJBTTemFCneJ3Ff/3Vb3R8gqx9YUJsfGUyGOl8CiTJ
	 uQhnnV+wtoF2EC8JTr5XuLdHUbpVMNLgHlMfYjddDnzRfIbW5FmhTfh2Iieqjz1SUWqWw
	 jVNBKsrlpH/NqeEc/6VPOys+vy5XR/TQiNHKWqK4K7kBN8ULTiO/fl98kR//UW+IGYFp4
	 p5urTpGVfDWwIFPRT4knH63YdAzQZ1TpB8yYmiSzI4Uya3eipI7P2PTAwNVgScBY21K5n
	 YXMlgt4yIw9BKLvHUS3apOBSX9UQ2/WDH8sW8X5eaBCOEuL//Rp0ZKNnCI/64VxRpbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798298587;
	bh=v4VeU39QXJGg8gj6LWEGzJBfe8sUxJPTgYpPmKkTZII=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=JZe2lUBmXbYShbyjp9lXSXe0enEnCOGDoKh4BFfNN3K4NUfmIOodu5anjaVO8pl2e
	 h+bl6D5o1T7Ih8OQWrlMOLoo1f4r6nqM943ow4yoLYKGLm44AcMFRo2JUPem0hkaiT
	 siqoT8EoKxabnDzzlc3kIzflG98JBpcJzRD1ANt+auuKQiuc6ZzICNeIpDr3yIY8bL
	 kbIBUH1EfueEuADi2lBH5ECxSMXmUH5RRvf+RJSwV1rLmcbsyxX0Kg4SJDXeqhXLHv
	 2MhLzvkCJMGnLB6PbOEqeGugOYocHBHWaYz0AVmSLbgeM2djr+y+c7vaQdtByJLNUJ
	 fyYtXfL+i51jA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF29260619;
	Sat, 26 Dec 2026 15:23:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 44E56389
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 423AB40042
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RNhYF_FKjqJS for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 23:24:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8C3A9400A9
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+ricardo.pardini.net@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ckHilrmb
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8C3A9400A9
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7486B42A42;
 Fri, 25 Dec 2026 23:24:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A07F61F000D9;
 Fri, 25 Dec 2026 23:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241079;
 bh=v4VeU39QXJGg8gj6LWEGzJBfe8sUxJPTgYpPmKkTZII=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ckHilrmbHtOGGjANT+b4iobC8fz6EOrhMvcTmPB81Ikpgnc7T27Hq/8JTJakiP8VH
 NAzwZXMhdExVUftEYKEGjet1r2CeZvyKSPqC1euLd4uAsyzRqil2KJ7qlEIRuqaEqM
 tyJcmTN8GDm7XCUcuAF0xwbkl1W/qFOUTY+fWHsJdl9GDr8xA9I3b912Ir1ue9Aao8
 N/+hnWtpCFdkIhsClH2gwJ5T79lRNIStSSxu+mTICGmMpgmjZ5bvlBYMSJer1ozmQk
 25HW2jCHYwDIOn57fy//zkx8foro8tMut7g57eFfVehoCaDt8DsemOuaOuiLwjb0aF
 dSMymqgHuh0qw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2FE5557ABC;
 Fri, 25 Dec 2026 23:24:38 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sat, 26 Dec 2026 00:24:36 +0100
Subject: [PATCH RFC 5/6] rockchip: boot_mode: Support a recovery button in
 /options/u-boot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-rockchip-download-key-v1-5-8820397a9455@pardini.net>
References: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
In-Reply-To: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Quentin Schulz <u-boot@0leil.net>, Ricardo Pardini <ricardo@pardini.net>, 
 Jonas Karlman <jonas@kwiboo.se>, Johan Jonker <jbx6244@gmail.com>, 
 Tianling Shen <cnsztl@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5557;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=XXeUWeZuYkzsjP/Ir3o+t/Ccwdl4Wrhve/1oQHbf1XU=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrLvszMt7RR6bTNpDw8SGfVRuVh4HHJm/oI2zYT
 Qcqd7Q2e3SJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCay77MwAKCRA7Xj/jnsft
 6emtCACEV9gyiCmILwwYOOBPVxkYH/GHzxw2mgoL14xzIYladxcR4F9Xykoe+OBJYQj3rOd1ZVF
 Tln6bAefAqGJS5wzrPMU8+OHPwUol75aQ/OOFt9TcP07pgM6z/6uxKoToQXNKlro2gYEwgpuEQN
 2X3UXNldEwgfaAo0TtJOwanENZT4PaeZxP6ysUr6CbiNgJGL8LGqAMrc3zjlqxtwTAaH1b5i8U7
 vJI7vX7Dya1mwxXPfCpfLjIZRaB0O34g2GQStDs3wyqpfa8G627A3j7mcetkGpVjpquemM4BKPi
 YdbfD9hqVLzhst9LOrE8wTU/IyTgdcyBICw1ah4l/KFnbxgK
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

Which ADC channel (or GPIO) the download key is on, and what a pressed
key reads, is board specific. The device tree already describes such
keys as buttons, e.g. an adc-keys node with a press-threshold-microvolt,
so let a board point at one instead.

Read the download key from the button referenced by the recovery-button
property of /options/u-boot, using the button uclass, before the ADC
paths. A board -u-boot.dtsi can reference a button from the upstream
DTS by path, so no label is needed:

  / {
  	options {
  		u-boot {
  			recovery-button = <&{/adc-keys/button-recovery}>;
  		};
  	};
  };

The optional recovery-action ("bootrom", "ums" or "rockusb") and
recovery-action-args properties override the Kconfig action and its
arguments.

Boards without a recovery-button keep the current behavior.

Suggested-by: Jonas Karlman <jonas@kwiboo.se>
Suggested-by: Tianling Shen <cnsztl@gmail.com>
Link: https://lore.kernel.org/r/20260610030154.173455-1-cnsztl@gmail.com
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 arch/arm/mach-rockchip/Kconfig     | 11 ++++--
 arch/arm/mach-rockchip/boot_mode.c | 71 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 79 insertions(+), 3 deletions(-)

diff --git a/arch/arm/mach-rockchip/Kconfig b/arch/arm/mach-rockchip/Kconfig
index 25a59f45be9..c11b6405327 100644
--- a/arch/arm/mach-rockchip/Kconfig
+++ b/arch/arm/mach-rockchip/Kconfig
@@ -665,6 +665,10 @@ choice
 	  What U-Boot proper does when it finds the download (recovery) key
 	  pressed at boot.
 
+	  The recovery-action ("bootrom", "ums" or "rockusb") and
+	  recovery-action-args properties of /options/u-boot in the device
+	  tree override this and ROCKCHIP_RECOVERY_ACTION_ARGS.
+
 config ROCKCHIP_RECOVERY_ACTION_BOOTROM
 	bool "Reset to BootROM download (MaskROM) mode"
 	help
@@ -703,9 +707,10 @@ config ROCKCHIP_RECOVERY_ADC
 	  ROCKCHIP_RECOVERY_ADC_CHANNEL, with a threshold that works for
 	  any SARADC resolution (10, 12 or 13 bits).
 
-	  When disabled, the download key is read as before: only from an
-	  ADC device named "saradc*", channel 1, pressed if the raw value
-	  is 0-30.
+	  A recovery-button in /options/u-boot in the device tree takes
+	  precedence. When neither is set, the download key is read as
+	  before: only from an ADC device named "saradc*", channel 1,
+	  pressed if the raw value is 0-30.
 
 config ROCKCHIP_RECOVERY_ADC_CHANNEL
 	int "SARADC channel of the download key"
diff --git a/arch/arm/mach-rockchip/boot_mode.c b/arch/arm/mach-rockchip/boot_mode.c
index 4b53b1ebf69..231e77339f1 100644
--- a/arch/arm/mach-rockchip/boot_mode.c
+++ b/arch/arm/mach-rockchip/boot_mode.c
@@ -5,6 +5,7 @@
 
 #include <adc.h>
 #include <bootstage.h>
+#include <button.h>
 #include <cli.h>
 #include <command.h>
 #include <env.h>
@@ -12,6 +13,7 @@
 #include <asm/io.h>
 #include <asm/arch-rockchip/boot_mode.h>
 #include <dm/device.h>
+#include <dm/ofnode.h>
 #include <dm/uclass.h>
 #include <linux/printk.h>
 
@@ -112,8 +114,53 @@ static int rockchip_dnl_key_adc_pressed(void)
 }
 #endif
 
+/*
+ * Read the download key from the button referenced by the recovery-button
+ * property of /options/u-boot, e.g. in a board -u-boot.dtsi:
+ *
+ *	/ {
+ *		options {
+ *			u-boot {
+ *				recovery-button = <&{/adc-keys/button-recovery}>;
+ *			};
+ *		};
+ *	};
+ *
+ * Return: 1 if pressed, 0 if not, -ENOENT if no recovery-button is set.
+ */
+static int rockchip_dnl_key_button_pressed(void)
+{
+	struct udevice *dev;
+	enum button_state_t state;
+	ofnode node;
+	int ret;
+
+	if (!CONFIG_IS_ENABLED(BUTTON) ||
+	    ofnode_options_get_by_phandle("recovery-button", &node))
+		return -ENOENT;
+
+	ret = uclass_get_device_by_ofnode(UCLASS_BUTTON, node, &dev);
+	if (ret) {
+		pr_err("%s: recovery-button %s is not a button: %d\n",
+		       __func__, ofnode_get_name(node), ret);
+		return 0;
+	}
+
+	state = button_get_state(dev);
+	printf("download key: %s %s\n", dev->name,
+	       state == BUTTON_ON ? "pressed" : "released");
+
+	return state == BUTTON_ON;
+}
+
 __weak int rockchip_dnl_key_pressed(void)
 {
+	int pressed;
+
+	pressed = rockchip_dnl_key_button_pressed();
+	if (pressed >= 0)
+		return pressed;
+
 #if CONFIG_IS_ENABLED(ROCKCHIP_RECOVERY_ADC)
 	return rockchip_dnl_key_adc_pressed();
 #elif CONFIG_IS_ENABLED(ADC)
@@ -157,10 +204,34 @@ enum rockchip_recovery_action {
 	RECOVERY_ACTION_ROCKUSB,
 };
 
+/*
+ * The recovery-action and recovery-action-args properties of
+ * /options/u-boot override the Kconfig action and arguments.
+ */
 static enum rockchip_recovery_action rockchip_recovery_action(const char **args)
 {
+	const char *action, *dt_args;
+
 	*args = CONFIG_ROCKCHIP_RECOVERY_ACTION_ARGS;
 
+	dt_args = ofnode_options_read_str("recovery-action-args");
+	if (dt_args)
+		*args = dt_args;
+
+	action = ofnode_options_read_str("recovery-action");
+	if (action) {
+		if (!strcmp(action, "bootrom"))
+			return RECOVERY_ACTION_BOOTROM;
+		if (!strcmp(action, "ums") &&
+		    IS_ENABLED(CONFIG_CMD_USB_MASS_STORAGE))
+			return RECOVERY_ACTION_UMS;
+		if (!strcmp(action, "rockusb") && IS_ENABLED(CONFIG_CMD_ROCKUSB))
+			return RECOVERY_ACTION_ROCKUSB;
+
+		pr_warn("%s: recovery-action \"%s\" not supported\n",
+			__func__, action);
+	}
+
 	if (IS_ENABLED(CONFIG_ROCKCHIP_RECOVERY_ACTION_UMS))
 		return RECOVERY_ACTION_UMS;
 	if (IS_ENABLED(CONFIG_ROCKCHIP_RECOVERY_ACTION_ROCKUSB))

-- 
2.56.1


