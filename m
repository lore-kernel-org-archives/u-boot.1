Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DD1606A685
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 13:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qnp0cA8K;
	dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aSeOAOv7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EC8EC606D5;
	Wed, 30 Dec 2026 13:44:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LzIM9_3lmuwh; Wed, 30 Dec 2026 13:44:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 09B0A606A6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798638267;
	b=W0mOGNMCESyUj178D71LJNr546IlWR5Ax82zpDOCkRhldIxKaoOPetlcrKiho/PwZYwn
	 4CeS4Twy8tIpBXHaaUVp7DZtYIPMsWLW/LuTJBGFgtFNxRmZ4MqbQxryiJhi1VH8AY3cW
	 FW8iQBF199guhWgan5783tkPd1S5qdMPfoGutIeI0HqZNREiS//8NcsgzD6SNy5FS3RSY
	 iF6yVrbl6ghq7DFQmp1VXcTaTArT2YCmAWJqePHG6msd51bSDkYouxiN6YTx71YDbSODx
	 hi+esmsITrOM/pYl7G8ZBIr2J+upZva8wzlmWf84gSvRlaoVCFqyAeIxjCyDLHATG5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798638267;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=u8wvQ733NZYxz/Ks0+dyZ/lV2flvUchkRJo6+WxGcDs=;
	b=ILFqIkjv9YGvcWpH/NKNJq/63o16Y2z1Vv6qYWJq67iXsg549cp2Aup9PDS6vJnr1fSY
	 3B7iexyYhEzRKmZQNxa6KCaqdDgy+he1U12KD4bhriX1OgyviU6XqlhN2/Kd6xDqdewju
	 DnqIKrCaC7cgdLVhNMutf6EOwFGvE4N7Y342lbf0hEsDdQeMDLnt2ceqbCpPMDK8rf73o
	 KDyLy/SwxiSLvIGacgiil/9POx4572B1NAACoQZqcMNydZy6w1LHf4vcucfpADesLMxpd
	 Pmf1VpHcXdM25+38z/u9CMFSfqy+1z/dOTdfYeRFXh++kS5pIiHCnCewX32+B0kTWHg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798638267;
	bh=u8wvQ733NZYxz/Ks0+dyZ/lV2flvUchkRJo6+WxGcDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qnp0cA8KvhUIAxlgaP8UpTb5vg4faW57elWIcaa9V5tEm3kez/e0v+kyX48NrMyGq
	 NhHw4sKAGWG9IMVnpSH0H49cxa5KBaTcVLbJcql6vaPbx7odB5HQgpNLwGCPxGFWMq
	 HjgbifZpLl+rdp06K70dqSbGCEIBrhIt01hXPSfkAk71gwrAlHrTaHxErFmKj/WV0o
	 FlrRHTyonr2/hUjnXh+zcfHcP6qHqVR0Jayywv2tf2khZD1xkhWqT1RyJ9C0VPRiYY
	 NaP70cuYYEUd12M3A8HCTDFnujV5H3qA8QfJ46ghPK4Hs0xlti9Yk50hxV4dNb+YAa
	 1WIOAr7opVy2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 09B0A606A6;
	Wed, 30 Dec 2026 13:44:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 07523D7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 13:44:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E10694039C
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 13:44:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zgh3RYYm9hUy for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 13:44:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 016CC40352
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1331"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com;
 envelope-from=sergio.prado@e-labworks.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=fail (p=none dis=none)
 header.from=e-labworks.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=e-labworks-com.20260707.gappssmtp.com
 header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=aSeOAOv7
Received: from mail-dy1-x1331.google.com (mail-dy1-x1331.google.com
 [IPv6:2607:f8b0:4864:20::1331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 016CC40352
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 13:44:24 +0000 (UTC)
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38abd922fc3so11291239eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798638264; x=1799243064;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u8wvQ733NZYxz/Ks0+dyZ/lV2flvUchkRJo6+WxGcDs=;
 b=aSeOAOv7cjuYG3DuI6BvU9G9DBXS06BcAsXIRKKoL1ducThWWAgZWHtAQ4nL1sB190
 uKyIDbYcH+CTXmfr+7GtwkU/c9E603SW1Oq1hzY1jrhYna/DAmcp9I82ngBL9XbPnaAp
 7FurVYcQ7p1kqKrKTp2Jf1ioTys962DS3xHJa956S9F9u1p1o0f4cEHgAprxatYE3Ryi
 8reK88C/HdkG6lmzEI8hcSJoDYvi+buaeFcxwuw41pkbIZyF8j5w39FDpZOopLrTP/CU
 dvXlc89z87uJ6Ej15R+cOGMvp9rRT8zv2sHcR7XadOjs/2VCxfoqGSRrlau87RNEv+Vc
 N3wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798638264; x=1799243064;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=u8wvQ733NZYxz/Ks0+dyZ/lV2flvUchkRJo6+WxGcDs=;
 b=JRPCjVXmcUU0G90cHl9a1BRLJRkGOsj5Voyeb+TxFn8fh323ZVsv8eGMlpkmzt8UvS
 hC7lRojrgkhT0bd23srN77TBqNJisbi9WkmF3IexkZhu9j5SngxgEZltDiFhVJqby7pc
 1WvybnyERgXFqKsfb869MZ2f17qx+QFIxglMbsiSOWf0f6jW5zAtyX72oBtYtB3MN1Xh
 NyVMOxztAiYYLW7GR1otwVuy4KAhzSLPyI6781G0rsIgBpOTOEwlUeB2oTKbm/uZYqa9
 dj6l4akezLSFeDEsRuN7LoL/WAJzJf/wOt2xdE7qIvQ980KOwrmvJF2A+ucXamdOrbhy
 WtcQ==
X-Gm-Message-State: AB4q+uGyD0gOuLTOdo+x8juKXHqOaMueMc/AXfVt6HNf/WYp0Sm4BgHp
 dooi1bD7iTYn3cR3U5UN6OqLLfGt7jv66tb21i9uZVDpxC5ttAXeaTdLNp8xCiZG+48Ggk81DQO
 q4H3a
X-Gm-Gg: AZFdTZdSe8pT+/LlrFFZZRo5RasgkmW3iKd+azVpbce+1mjrLRw8rUAKEO/hrhL6kw2
 fwT7yURkodvyggbj79cG7+Ef22FLAR8qtY4NkbSgnBiXJq3Ck3d5tAVXw86rGrR6gusAzUlmQTD
 8YVJBQK9NBQtIsRTnt1Rnkz9cOd6FqGljqSps/UsjU6wydrqSVavyByd6wbR19GFwpkIu3I4ZhI
 tDNoCfdWuJVb1wQAenKqCNnG+UxhTjZrqnW5CeU5PoYWIOXJyWEbomdkLw1kKrjFvHB4RNxwI5Q
 j43EOspWkfAeEIJJtTJV8fxgCxD/KevAMdE2G9Adj+ZSxmpX9v59P5XKYqRe1XvWP+BQZNwur0p
 iby52tAsATLWdiEnPVfqXgjSGqdavDT/Z5tYcYYIJIryx3ma0u01/p8heACDNIvyR06mGJ/KbXr
 33yf9G8z8a7XiQ38qT4nM1apEu4rqA3NW4+T91OBRIBAlyRHCXJGhZmIA8x8W5jwANBrurMkGSQ
 sScp3e1Fb+yY4v7R42x9GUuOnn3eJYDZaLmGDTsI9sw2tVQSSuPlyxNjuqoTjuczPEDzkK6f4jP
 oDEXo5HtdFvq/VuYUgbSkERJd/oBX9NdEUSLNkVePBGXuPxzWpGHelOvmv+ToSnJCQMmLO2ZEEP
 FTqtoG46SgM7VlsVvXA==
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id
 5a478bee46e88-38b2788a73emr39478388eec.18.1798638263369; 
 Wed, 30 Dec 2026 05:44:23 -0800 (PST)
Received: from desktop.. ([2804:7f0:6403:d0b7:dc17:2dff:6977:3545])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2c04302asm53651071eec.13.2026.12.30.05.44.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 05:44:22 -0800 (PST)
From: Sergio Prado <sergio.prado@e-labworks.com>
To: u-boot@lists.u-boot-project.org
Cc: Sergio Prado <sergio.prado@e-labworks.com>,
 David Lechner <dlechner@baylibre.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Simon Glass <sjg@chromium.org>, Fabio Estevam <festevam@gmail.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Marek Vasut <marex@nabladev.com>, jeremie.dautheribes@bootlin.com
Subject: [PATCH v2] binman: nxp_imx8mcst: allow enabling fast authentication
 via environment
Date: Wed, 30 Dec 2026 10:44:04 -0300
Message-Id: <20261230134404.3203488-1-sergio.prado@e-labworks.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261117091521.3743071-1-sergio.prado@e-labworks.com>
References: <20261117091521.3743071-1-sergio.prado@e-labworks.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All the signing parameters of the nxp_imx8mcst etype can be set through
environment variables, which lets a build system use its own key
material without modifying the device tree. The fast authentication
method is the exception, since it can only be enabled with the
nxp,fast-auth device tree property.

Add the FAST_AUTH environment variable, which overrides the device tree
property. FAST_AUTH=1 enables fast authentication and FAST_AUTH=0
disables it. Any other value is an error, so that a typo does not
silently select the wrong authentication method.

Add tests to check that FAST_AUTH=1 enables fast authentication, that
FAST_AUTH=0 overrides the nxp,fast-auth property and that other values
are rejected. Move the code that reads the CST configuration file to a
helper, shared with the SRK index test.

Signed-off-by: Sergio Prado <sergio.prado@e-labworks.com>
---
Changes in v2:
- Accept only 0 and 1 in FAST_AUTH, and raise an error for other values
- Document both values
- Use the new helper in testNxpImx8mCSTSrkIndex too
- Add a test for invalid values

 doc/imx/habv4/guides/mx8m_spl_secure_boot.txt |  2 +-
 tools/binman/etype/nxp_imx8mcst.py            |  8 ++-
 tools/binman/ftest.py                         | 68 +++++++++++++++++--
 3 files changed, 71 insertions(+), 7 deletions(-)

diff --git a/doc/imx/habv4/guides/mx8m_spl_secure_boot.txt b/doc/imx/habv4/guides/mx8m_spl_secure_boot.txt
index 163e6c600a21..c9a002f8aec4 100644
--- a/doc/imx/habv4/guides/mx8m_spl_secure_boot.txt
+++ b/doc/imx/habv4/guides/mx8m_spl_secure_boot.txt
@@ -180,7 +180,7 @@ Note that environment variables override DT properties.
 +--------------------+-------------+------------------------------------------------------------------+
 | nxp,img-crt        | IMG_KEY     | full path to the IMG Key IMG1_1_sha256_4096_65537_v3_usr_crt.pem |
 +--------------------+-------------+------------------------------------------------------------------+
-| nxp,fast-auth      |             | enable fast authentication method                                |
+| nxp,fast-auth      | FAST_AUTH   | enable (1) or disable (0) fast authentication method             |
 +--------------------+-------------+------------------------------------------------------------------+
 | nxp,srk-crt        | SRK_KEY     | full path to the SRK Key SRK1_sha256_4096_65537_v3_ca_crt.pem    |
 +--------------------+-------------+------------------------------------------------------------------+
diff --git a/tools/binman/etype/nxp_imx8mcst.py b/tools/binman/etype/nxp_imx8mcst.py
index 02ef9c255860..b51cc939a87a 100644
--- a/tools/binman/etype/nxp_imx8mcst.py
+++ b/tools/binman/etype/nxp_imx8mcst.py
@@ -80,7 +80,13 @@ class Entry_nxp_imx8mcst(Entry_nxp_imxcst):
         self.loader_address = fdt_util.GetInt(self._node, 'nxp,loader-address')
         self.srk_index = os.getenv(
             'SRK_INDEX', fdt_util.GetInt(self._node, 'nxp,srk-index', 0))
-        self.fast_auth = fdt_util.GetBool(self._node, 'nxp,fast-auth')
+        fast_auth = os.getenv('FAST_AUTH')
+        if fast_auth is None:
+            self.fast_auth = fdt_util.GetBool(self._node, 'nxp,fast-auth')
+        elif fast_auth in ('0', '1'):
+            self.fast_auth = fast_auth == '1'
+        else:
+            self.Raise(f"Invalid FAST_AUTH value '{fast_auth}' (must be 0 or 1)")
         if not self.fast_auth:
             self.csf_crt = os.getenv(
                 'CSF_KEY', fdt_util.GetString(self._node, 'nxp,csf-crt',
diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index b2d41bb76699..5d137d8242da 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8263,6 +8263,19 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         with self._MockCstRunCmd():
             self._DoTestFile('vendor/nxp_imx8_csf.dts')
 
+    def _ReadNxpImx8mCSTConfig(self):
+        """Read the CST configuration file written by nxp-imx8mcst
+
+        Returns:
+            configparser.ConfigParser: Parsed configuration
+        """
+        cfg_fname = glob.glob(
+            tools.get_output_filename('nxp.csf-config-txt.*'))[0]
+        config = configparser.ConfigParser()
+        config.optionxform = str
+        config.read(cfg_fname)
+        return config
+
     def testNxpImx8mCSTSrkIndex(self):
         """Test that nxp,srk-index selects the SRK key used for signing"""
         ivt_data = struct.pack('<I', 0x412000d1)
@@ -8276,13 +8289,58 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         err = stderr.getvalue()
         self.assertRegex(err, "Image 'image'.*missing bintools.*: cst")
 
-        cfg_fname = glob.glob(
-            tools.get_output_filename('nxp.csf-config-txt.*'))[0]
-        config = configparser.ConfigParser()
-        config.optionxform = str
-        config.read(cfg_fname)
+        config = self._ReadNxpImx8mCSTConfig()
         self.assertEqual('2', config['Install SRK']['Source index'])
 
+    def testNxpImx8mCSTFastAuthEnv(self):
+        """Test that FAST_AUTH=1 enables fast authentication"""
+        ivt_data = struct.pack('<I', 0x412000d1)
+        ivt_data += b'\x00' * 20
+        ivt_data += struct.pack('<I', 0)
+        ivt_data += b'\x00' * 36
+        self._MakeInputFile('imx8m-ivt.bin', ivt_data)
+        with unittest.mock.patch.dict('os.environ', {'FAST_AUTH': '1'}):
+            with terminal.capture() as (_, stderr):
+                self._DoTestFile('vendor/nxp_imx8_csf.dts',
+                                 force_missing_bintools='cst')
+        err = stderr.getvalue()
+        self.assertRegex(err, "Image 'image'.*missing bintools.*: cst")
+
+        config = self._ReadNxpImx8mCSTConfig()
+        self.assertIn('Install NOCAK', config)
+        self.assertNotIn('Install CSFK', config)
+        self.assertNotIn('Install Key', config)
+
+    def testNxpImx8mCSTFastAuthEnvDisable(self):
+        """Test that FAST_AUTH=0 overrides the nxp,fast-auth property"""
+        fit_data = struct.pack('<I', 0xedfe0dd0)
+        fit_data += b'\x00' * 60
+        self._MakeInputFile('imx8m-fit.bin', fit_data)
+        with unittest.mock.patch.dict('os.environ', {'FAST_AUTH': '0'}):
+            with terminal.capture() as (_, stderr):
+                self._DoTestFile('vendor/nxp_imx8_csf_fast_auth.dts',
+                                 force_missing_bintools='cst')
+        err = stderr.getvalue()
+        self.assertRegex(err, "Image 'image'.*missing bintools.*: cst")
+
+        config = self._ReadNxpImx8mCSTConfig()
+        self.assertNotIn('Install NOCAK', config)
+        self.assertIn('Install CSFK', config)
+        self.assertIn('Install Key', config)
+
+    def testNxpImx8mCSTFastAuthEnvInvalid(self):
+        """Test that FAST_AUTH values other than 0 and 1 are rejected"""
+        self._MakeInputFile('imx8m-fit.bin', b'\x00' * 64)
+        for value in ('y', ''):
+            with self.subTest(value=value):
+                with unittest.mock.patch.dict('os.environ',
+                                              {'FAST_AUTH': value}):
+                    with self.assertRaises(ValueError) as exc:
+                        self._DoTestFile('vendor/nxp_imx8_csf_fast_auth.dts',
+                                         force_missing_bintools='cst')
+                self.assertIn(f"Invalid FAST_AUTH value '{value}' (must be 0 or 1)",
+                              str(exc.exception))
+
     def testNxpImx8mCSTBintool(self):
         """Test the cst bintool run() and fetch() methods"""
         cst = bintool.Bintool.create('cst')
-- 
2.34.1

