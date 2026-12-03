Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66798606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AqHDvIsp;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=UhUJmxZq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E5FD40B52;
	Thu,  3 Dec 2026 14:04:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gmlDSVKG-57n; Thu,  3 Dec 2026 14:04:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EA25640C66
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306667;
	b=parj8Cx2PXhoTTtMOWAT/QwbF5g21+rAGbNPv4PrgDjuPsZ6dxeE5GFhqqpSBqzsOwQE
	 XOWIsNqmp/ypwYyib5lxRXKrbl0KOc9K0GsvKbhIgo5EYyYk03vmoTFFFlWfiNiMx7BAM
	 kAax2uhHlLC/AKJ/anuPAzGYON0KuTwTMIrCB89m684F6WR2dZ+Iuh8T+b7Eq0QNL+hEb
	 G/htZbEW4y1m14tmPdVCsEJlOfF2TUsO5T9CHLCla7pMe0nZK9Lj8DUm6lY14U2I1bUlo
	 TVA1z5L/QgPScEjNL0PrGO2Qi6ZKQLHIKZ7rimmqo5oIAX9Inf+eNC4KqsXJIZ4yFvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306667;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=N4wsuFbUF6QXPILSheRbuqaNzQXhjdxQBxxK7NJhrPw=;
	b=D+hv3yqH8SQ2qSXWaVAmeI2skCQJc6XCS9WpaQDKiKrFzJaT1lMRuza95sezLOJCoRb+
	 zsRrsmH1Q7RNhKKjaAwh2N1ae3qcr0CvPKZqVDyBjvqfd2/X29tCrBUd4u96SxovPUQJL
	 m80F5zVpyRj2amk9rAcHHhv6gr0h7GEQ+cpDDP1xA0S9fbmhhXSUyIMrvWIqyIFU4xy3w
	 0fmHBbOt9h13Q7+zT8MtJZVEqcu2aDuPtjyJ78Ej4fMxRVqkeEMv27jWhJiyxdaAY9p2Z
	 aQVeIn2gsm78T69SrffwdBv7mzrR2H+faGNx7/6mi38QnDx0vBhePeJOmrXn9EHAR6A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306667;
	bh=N4wsuFbUF6QXPILSheRbuqaNzQXhjdxQBxxK7NJhrPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AqHDvIspeg2zd8NJylCQXd9/5JzqiQNM7nqTX2E8BEwwZ/MTTotog6iaDsfL2RRzl
	 ZuskVdLyKL/LV4vmGk9+JPLSIy98VbVChB8MqtO/BSP1pv3cyvbrSbCRK5uaLSSzFm
	 LgJ6pSLcxXUSOiAWnZkdaHCQwSIlTe3E/db6iKfLPG2zbiPd1WyVlts5EUK8yEXLbJ
	 6TcNtyNhQzbnp60RCKcb9c7N6kenzs+PcEb+BGp76oRMRFZpwDbpVza4QzyIEfRZg2
	 p9qxzXsMiCVNg13Z5jiAN1VEEcWjUrQWqQ5n4UQpqgNGUL85mEwLvCbK0KA3tST6DX
	 w7JQwb46YMceA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA25640C66;
	Thu,  3 Dec 2026 14:04:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DBB509C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C0DCE615B5
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7067hs2gnHDO for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:04:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F07B761ABB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=45.157.188.10
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=45.157.188.10;
 helo=smtp-bc0a.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=UhUJmxZq
Received: from smtp-bc0a.mail.infomaniak.ch (smtp-bc0a.mail.infomaniak.ch
 [45.157.188.10])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F07B761ABB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:04:16 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgGZl0VfSz1g6;
 Thu,  3 Dec 2026 15:04:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796306654;
 bh=N4wsuFbUF6QXPILSheRbuqaNzQXhjdxQBxxK7NJhrPw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=UhUJmxZq/L6ZKVsZ00zEu8mBhu2SEaN0DoUTA48kAZkS+ZAEHt47bDhunMLxpby8g
 b1Q/WyyKKEpNg37DAR8LfyxQArxbDyANxoeRJkJudxGvuM6+Hh/3WQa2MBDtDltytF
 kbcDleycIOSyNkMmhqi1opkeceSuYJJ4G5PpC4gyFJpiXQl0nby5TpbwHj7EPaW2Am
 8LkGuJrbC9e3m/68PWxxu8BghvJQcoStCtZHneu/PpW28NLVSQiXBqb8fSYZjKkVRv
 YJ4q3ia8uSoQD2bNuqXTykMs1vmB/V4yGpMo6rkPxtFcB5BcAPSZmq+ZjC5xZcKMEp
 7dDrCN0g2ltrg==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jgGZj3cTlzgjB; Thu,  3 Dec 2026 15:04:13 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 15:03:43 +0100
Subject: [PATCH 05/10] binman: test: fix _CheckSign passing with control
 DTB without signature node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-binman-test-misc-v1-5-eb7dcb980c12@cherry.de>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
In-Reply-To: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
To: u-boot@lists.u-boot-project.org, 
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: David Lechner <dlechner@baylibre.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 =?utf-8?q?Konrad_Vit=C3=A9?= <konrad.vite@cherry.de>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

fit_check_sign happily succeeds if it is provided a control DTB without
any signature node. This is obviously not what we want to do when
checking whether a fit FIT is properly signed in our unit tests,
therefore let's add safeguards such that no control DTB without a
signature node can pass _CheckSign.

Note that no existing tests checking FIT signature is impacted by the
issue, I only hit this while making a mistake when developing new tests.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 41 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 37 insertions(+), 4 deletions(-)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index d23b186aa84d..8c6c190a22e1 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -767,9 +767,42 @@ class TestFunctional(unittest.TestCase):
         AddNode(dtb.GetRoot(), '')
         return tree
 
-    def _CheckSign(self, fit, key):
+    def _CheckSign(self, fit, dtb, key, required):
+        """Verify signature of fit FIT with control DTB dtb.
+
+        Args:
+            fit: filepath of the FIT image to verify
+            dtb: filepath of the control DTB used to verify fit FIT
+            key: suffix of the key- signature node in dtb
+            required: conf or image, value of required property in dtb signature
+                      node
+
+        Returns:
+            - True if fit_check_sign verifies fit with dtb and dtb contains a
+              signature node named after key with the appropriate required
+              property,
+            - False otherwise,
+        """
+        # fit_check_sign happily succeeds if the control DTB doesn't have a
+        # signature node, so let's make sure there's one and it contains what
+        # we're expecting.
+        dtb_data = fdt.Fdt(dtb)
+        dtb_data.Scan()
+        signature_node = dtb_data.GetNode('/signature')
+        if signature_node is None:
+            self.fail('Expected signature node')
+            return False
+
+        key_node = signature_node.FindNode(f"key-{key}")
+        if key_node is None:
+            self.fail(f'Expected key-{key} node')
+            return False
+        if fdt_util.GetString(key_node, "required") != required:
+            self.fail(f'Expected required = "{required}" in key-{key} node')
+            return False
+
         try:
-            tools.run('fit_check_sign', '-k', key, '-f', fit)
+            tools.run('fit_check_sign', '-k', dtb, '-f', fit)
         except:
             self.fail('Expected signed FIT container')
             return False
@@ -7035,7 +7068,7 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         # do sign with private key
         control.SignEntries(fname, None, private_key, 'sha256,rsa4096',
                             ['fit'])
-        is_signed = self._CheckSign(fit, dtb)
+        is_signed = self._CheckSign(fit, dtb, 'test_key', 'conf')
 
         self.assertEqual(is_signed, True)
 
@@ -7053,7 +7086,7 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         # do sign with private key
         self._DoBinman(*args, 'sign', '-i', fname, '-k', private_key, '-a',
                        'sha256,rsa4096', '-f', fit, 'fit')
-        is_signed = self._CheckSign(fit, dtb)
+        is_signed = self._CheckSign(fit, dtb, 'test_key', 'conf')
 
         self.assertEqual(is_signed, True)
 

-- 
2.56.1

