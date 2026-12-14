Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B5A606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 23:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NiTEPi/t;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=DSrtFMcA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E47E660ADE;
	Mon, 14 Dec 2026 23:19:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sTU7uQzKUFTE; Mon, 14 Dec 2026 23:19:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C106B60A94
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797290357;
	b=b7YfTz37HJy61WIG16If2WnEwjICpqq8AZAeYMskZ91c1axHPdMRMIKz/a73iPH50dhs
	 1RW1IzsS9XMNebgFhySIjTrFb32m5Yl809X5/siAbnuraBYZa2ZdudbF1UQR7s7CVUvJM
	 x7RfLajeafyi/MeWkXNuRQG8xdy+18Bf3KrFU7anRcLIYmYkgYSd1F0UDGQu7leF0oOCB
	 NHse3Z973wJV16ADIT0pIxnDvByu8/a7xgVcEy/IWDBV8w6XxkrTIVGh35ykytiZy2AER
	 41z6HucSC/tjI0/nJgV4+Zvmc+zpTByh8Uq5nkd5wAXaCMIuk1eTdDURIxOd421XZBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797290357;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6Y6Kf5y+wJ0BGhvM862kgBURDshQReh1zsEY8gwcwoM=;
	b=HmeWTO0YNmg/67m6HOFypeFx27FiZ1NgXpxaMPaaY+Cakgi/gvXWx88TRUR+qC5shwwi
	 y1RkT85hDraPpWpUkNMqGlyhH0Fu+JGyu4hKDqg/I41TEl3ekpTqlBYNSNdAtbKIb9bOR
	 JLj8XNxAjZExsAuBoGbSpIXoeyiXXtsKht7GngXHU3Llzp2AcNwPHb+5wIuR9q2Im/QdU
	 b2Mdqqi4Ne1XDh4e08/iDFPwv9HBjjHHkxLXAV6ujbdC1S8o79zEXY2T4VWczkGrWqqRN
	 aJJCo90Vdtm46KC9X99ODEw2WYzTsy3pzXg/NlvpjFcMH9m88+Uuo+dYBHT3XQhjzdA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797290357;
	bh=6Y6Kf5y+wJ0BGhvM862kgBURDshQReh1zsEY8gwcwoM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NiTEPi/tKqcETHiAfefNXkLywh3shvZ+Re+RTAVW62g81eRIjo/cPAqsYk3rMp1LA
	 fE8cH+wjJ0+0wIJfJVPlH1FoXFJeAjrDRrQA43Rh/yxJgfBwtPJre2K+cv8kCIZ/D0
	 qm7HlJjqh1EHvfZxoad6aubwhdUEPisV5Qxtr5dJD41OLsSVZOFKvCu7KMTd0x258o
	 F5oEqBC/AqURfu3TPa8Ms7ZoG5JDaLqt9RlM/XhleSE52lGV+ynzuWFxYl9d8XDdYX
	 zDXA7gXwMsj9HINRXk1rNabUcFg1QXSrc7ArpF4R6NAhBVbRp6quK2spcw3l5h/+uw
	 EW/Hl/8RK0hmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C106B60A94;
	Mon, 14 Dec 2026 23:19:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B49E025C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:19:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A5DB280D47
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:19:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BcXI3lrceo-4 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 23:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B471C80C76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=212.27.42.1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256
 header.s=smtp-20201208 header.b=DSrtFMcA
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B471C80C76
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:19:12 +0000 (UTC)
Received: from localhost.localdomain (unknown [91.160.0.144])
 (Authenticated sender: vjardin@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPSA id 3AD9AB00539;
 Tue, 15 Dec 2026 00:18:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1797290350;
 bh=182e9Z70Jk+sK4bt1L8k5YORC5MWORqCdkWOtNv2U6w=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=DSrtFMcAshlKwVtL6G203M9wyMN9B6faGgUNg2aiStO+T/CWdkBOB40UfDofz9lQc
 HfRNPWNRrisN+7PP0ZCSqKLMT5w+nqdz3Dn7peiUtDLoEl1fOYJAf8XyN87eRM8XBb
 sHBxXMvRQDZkLlJzYbQlC8SDU8BxuwGTT+wgZD/jz6A813/ZguPZNa5GlinhB0mXQZ
 OXH5aSPEbKF6l1knZTSxs6MddHRdRgBZwsECv5rky1ikR347t//GHGQT8Hc84X4EYy
 QlBikawby0m3xVcD1gNkjsjiyF6JU9E4SK1ogVwXKAWlOptpfd+dvlOd7wZBk4HS59
 WIdt0vwyPdWGQ==
From: Vincent Jardin <vjardin@free.fr>
To: u-boot@lists.u-boot-project.org
Cc: "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Peng Fan <peng.fan@nxp.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Fabio Estevam <festevam@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 David Lechner <dlechner@baylibre.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>
Subject: [PATCH v2 1/2] pinctrl: Increase length of pin name buffer
Date: Tue, 15 Dec 2026 00:18:17 +0100
Message-ID: <20261214231819.4099429-2-vjardin@free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214231819.4099429-1-vjardin@free.fr>
References: <20261214231819.4099429-1-vjardin@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pinmux status copies each pin name into a buffer of PINNAME_SIZE bytes
which is too short for some platforms.

On the LX2160A, xspi1-data74 and xspi1-data30 both become xspi1-dat:

  => pinmux status xspi1-data74
  xspi1-data74 not found

  => pinmux status xspi1-dat
  xspi1-dat : flexspi
  xspi1-dat : flexspi

Suggested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Vincent Jardin <vjardin@free.fr>
Link: https://lore.kernel.org/all/ax--CuE2f32nxmut@lxl00025.wbi.nxp.com/
---

Changes in v2:
- New patch: the pad-mux names are cut for pinmux status (Vladimir)

 doc/usage/cmd/pinmux.rst     | 58 ++++++++++++++++++------------------
 include/dm/pinctrl.h         |  2 +-
 test/cmd/pinmux.c            |  4 +--
 test/py/tests/test_pinmux.py | 40 ++++++++++++-------------
 4 files changed, 52 insertions(+), 52 deletions(-)

diff --git a/doc/usage/cmd/pinmux.rst b/doc/usage/cmd/pinmux.rst
index c066db1770c..40a5d272453 100644
--- a/doc/usage/cmd/pinmux.rst
+++ b/doc/usage/cmd/pinmux.rst
@@ -48,43 +48,43 @@ Example
     dev: pinctrl
     =>
     => pinmux status
-    P0        : UART TX.
-    P1        : UART RX.
-    P2        : I2S SCK.
-    P3        : I2S SD.
-    P4        : I2S WS.
-    P5        : GPIO0 bias-pull-up input-disable.
-    P6        : GPIO1 drive-open-drain.
-    P7        : GPIO2 bias-pull-down input-enable.
-    P8        : GPIO3 bias-disable.
+    P0                  : UART TX.
+    P1                  : UART RX.
+    P2                  : I2S SCK.
+    P3                  : I2S SD.
+    P4                  : I2S WS.
+    P5                  : GPIO0 bias-pull-up input-disable.
+    P6                  : GPIO1 drive-open-drain.
+    P7                  : GPIO2 bias-pull-down input-enable.
+    P8                  : GPIO3 bias-disable.
     =>
     => pinmux status P0
-    P0        : UART TX.
+    P0                  : UART TX.
     =>
     => pinmux status -a
     --------------------------
     pinctrl-gpio:
-    a0        : gpio input .
-    a1        : gpio input .
-    a2        : gpio input .
-    a3        : gpio input .
-    a4        : gpio input .
-    a5        : gpio output .
-    a6        : gpio output .
-    a7        : gpio input .
-    a8        : gpio input .
-    a9        : gpio input .
+    a0                  : gpio input .
+    a1                  : gpio input .
+    a2                  : gpio input .
+    a3                  : gpio input .
+    a4                  : gpio input .
+    a5                  : gpio output .
+    a6                  : gpio output .
+    a7                  : gpio input .
+    a8                  : gpio input .
+    a9                  : gpio input .
     --------------------------
     pinctrl:
-    P0        : UART TX.
-    P1        : UART RX.
-    P2        : I2S SCK.
-    P3        : I2S SD.
-    P4        : I2S WS.
-    P5        : GPIO0 bias-pull-up input-disable.
-    P6        : GPIO1 drive-open-drain.
-    P7        : GPIO2 bias-pull-down input-enable.
-    P8        : GPIO3 bias-disable.
+    P0                  : UART TX.
+    P1                  : UART RX.
+    P2                  : I2S SCK.
+    P3                  : I2S SD.
+    P4                  : I2S WS.
+    P5                  : GPIO0 bias-pull-up input-disable.
+    P6                  : GPIO1 drive-open-drain.
+    P7                  : GPIO2 bias-pull-down input-enable.
+    P8                  : GPIO3 bias-disable.
 
 Configuration
 -------------
diff --git a/include/dm/pinctrl.h b/include/dm/pinctrl.h
index 36db47802c7..86f3d487413 100644
--- a/include/dm/pinctrl.h
+++ b/include/dm/pinctrl.h
@@ -8,7 +8,7 @@
 
 #include <linux/errno.h>
 
-#define PINNAME_SIZE	10
+#define PINNAME_SIZE	20
 #define PINMUX_SIZE	90
 
 /**
diff --git a/test/cmd/pinmux.c b/test/cmd/pinmux.c
index 65974d03f88..d5f647e9710 100644
--- a/test/cmd/pinmux.c
+++ b/test/cmd/pinmux.c
@@ -19,11 +19,11 @@ static int dm_test_cmd_pinmux_status_pinname(struct unit_test_state *uts)
 
 	/* Test that 'pinmux status <pinname>' displays the selected pin. */
 	run_command("pinmux status a5", 0);
-	ut_assert_nextlinen("a5        : gpio output .");
+	ut_assert_nextlinen("a5                  : gpio output .");
 	ut_assert_console_end();
 
 	run_command("pinmux status P7", 0);
-	ut_assert_nextlinen("P7        : GPIO2 bias-pull-down input-enable.");
+	ut_assert_nextlinen("P7                  : GPIO2 bias-pull-down input-enable.");
 	ut_assert_console_end();
 
 	run_command("pinmux status P9", 0);
diff --git a/test/py/tests/test_pinmux.py b/test/py/tests/test_pinmux.py
index ee79e843341..1c8f890d30a 100644
--- a/test/py/tests/test_pinmux.py
+++ b/test/py/tests/test_pinmux.py
@@ -24,19 +24,19 @@ def test_pinmux_status_all(ubman):
     output = ubman.run_command('pinmux status -a')
 
     assert ('pinctrl-gpio:' in output)
-    assert ('a5        : gpio output .' in output)
-    assert ('a6        : gpio output .' in output)
+    assert ('a5                  : gpio output .' in output)
+    assert ('a6                  : gpio output .' in output)
 
     assert ('pinctrl:' in output)
-    assert ('P0        : UART TX.' in output)
-    assert ('P1        : UART RX.' in output)
-    assert ('P2        : I2S SCK.' in output)
-    assert ('P3        : I2S SD.' in output)
-    assert ('P4        : I2S WS.' in output)
-    assert ('P5        : GPIO0 bias-pull-up input-disable.' in output)
-    assert ('P6        : GPIO1 drive-open-drain.' in output)
-    assert ('P7        : GPIO2 bias-pull-down input-enable.' in output)
-    assert ('P8        : GPIO3 bias-disable.' in output)
+    assert ('P0                  : UART TX.' in output)
+    assert ('P1                  : UART RX.' in output)
+    assert ('P2                  : I2S SCK.' in output)
+    assert ('P3                  : I2S SD.' in output)
+    assert ('P4                  : I2S WS.' in output)
+    assert ('P5                  : GPIO0 bias-pull-up input-disable.' in output)
+    assert ('P6                  : GPIO1 drive-open-drain.' in output)
+    assert ('P7                  : GPIO2 bias-pull-down input-enable.' in output)
+    assert ('P8                  : GPIO3 bias-disable.' in output)
 
 @pytest.mark.buildconfigspec('cmd_pinmux')
 @pytest.mark.boardspec('sandbox')
@@ -74,12 +74,12 @@ def test_pinmux_status(ubman):
     assert (not 'pinctrl-gpio:' in output)
     assert (not 'pinctrl:' in output)
 
-    assert ('P0        : UART TX.' in output)
-    assert ('P1        : UART RX.' in output)
-    assert ('P2        : I2S SCK.' in output)
-    assert ('P3        : I2S SD.' in output)
-    assert ('P4        : I2S WS.' in output)
-    assert ('P5        : GPIO0 bias-pull-up input-disable.' in output)
-    assert ('P6        : GPIO1 drive-open-drain.' in output)
-    assert ('P7        : GPIO2 bias-pull-down input-enable.' in output)
-    assert ('P8        : GPIO3 bias-disable.' in output)
+    assert ('P0                  : UART TX.' in output)
+    assert ('P1                  : UART RX.' in output)
+    assert ('P2                  : I2S SCK.' in output)
+    assert ('P3                  : I2S SD.' in output)
+    assert ('P4                  : I2S WS.' in output)
+    assert ('P5                  : GPIO0 bias-pull-up input-disable.' in output)
+    assert ('P6                  : GPIO1 drive-open-drain.' in output)
+    assert ('P7                  : GPIO2 bias-pull-down input-enable.' in output)
+    assert ('P8                  : GPIO3 bias-disable.' in output)
-- 
2.43.0

