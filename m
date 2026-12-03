Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471CA606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qJM4xSvr;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=J9ZERVdo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17B4086648;
	Thu,  3 Dec 2026 17:20:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7RfalcN-3JJS; Thu,  3 Dec 2026 17:20:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 872AC867CF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318410;
	b=LaKZdgART5TK10yhSZu/HFTdr5Ps0uX/r8ZWmA5b8vKYScsgj4o/YnrGuPGhCjKe32DT
	 Nf4u3migBeSVTFXXBbxmNLwYzNJjXS62GOvhWL6GhSob/Z8jx74pnv1wOoJ0NZyoMw4V8
	 XjJ2HmRBZO9jpg61nrW9miBUgDEgDoL7Ma+M/nR9prdIT0gaccl+pUB8T+e65L/pEuojZ
	 ck3linlgTAaeKPnZHsG870To9p83do7Fbu0Wa/1IVGJS9codBl6THnpSMPuJ6jqun8lI3
	 aTYewIDRFu6r2FM6huG+aO0SmdIzrXfkbHKeCycG98wyU4I+KAtPAjQTgWzbgn0HJMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318410;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Zpi2Ao3+FHc8t0asL052VCpTY7Wyen5k2Q/KCzvXYMc=;
	b=oUzEQM08/4gqvC6x+VJWSzvltBBGFoc8d9llRtmYPOvRVNQPFpP0bEae5XqVsxltJXbt
	 t9oHmkWLdRa6J+6/VQgO/8m5CcGnyXBG7OpsLKE1JKlLnqL8MniEqG+T6vch1XpHEE7Wv
	 h+lsWMXZbEusvcBcUXU9ymTsVX+33EO2mmuXIu2UuDbRwlB3O0ZGDerA1P4mnioVtu1xa
	 FdW01FnutoV/Vg7bpM6JhN9ctq8dzHNcRvbJj+MTiH8Buj4EthL0OXgAuCpCgNPM8qRkM
	 pTgvxnsnXpmo6soty6BA5JcAF0XM/VYAN+lab2m5yzW9FoEMgO5zV5t9M4iDJzdEgcA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318410;
	bh=Zpi2Ao3+FHc8t0asL052VCpTY7Wyen5k2Q/KCzvXYMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qJM4xSvrvC3YZu0WrNBrsRF5h41P9K7gpIEJLkg+34szc26YdvVPOpTEY6EOu66JT
	 W/kGnVAcaxXFFOOAJL6yqPvvfhlSXI5M9VhWeydTESiY7uDN/Mop03mnvVxenTZMAz
	 FU1oqidVDJUmp6w9Tzwbo6SJ6i1rxI9i0LFKjNNXq8JrZnKc3E5ipwRpue4HLYWFG5
	 XQVPV6IW/LeH06HuF0ZYY4uZ/uEf7XcVq34ixQl2ntjde66I2SA3YhGIpQy0fh+Rbr
	 KncNAdlH3z1yfAEeIxvDRSX7PNfzCNrlBSAKPDkReXaaBg7tTzWInhZKx69nR9/7Mi
	 psWV7uafNIFzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 872AC867CF;
	Thu,  3 Dec 2026 17:20:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 335282C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1977940346
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MHw1w1h4DGDz for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2018C40344
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=J9ZERVdo
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2018C40344
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:42 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so80040f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318381; x=1796923181;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zpi2Ao3+FHc8t0asL052VCpTY7Wyen5k2Q/KCzvXYMc=;
 b=J9ZERVdoZbhHSPtDRoD+iHCGE/HxY6awl0iYGcihqVqc8gGAXKZjXZofkMvKS3QGCq
 Su2HhK9YiNkPcB9Zb437YJls3ohKogdtI/rWS7e3wLKdzYuy1QnZQa79kAUT1axuXm/Z
 9T9oLYRCP0FDXiFfM9Tb10zledKxatYZ9FwZY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318381; x=1796923181;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zpi2Ao3+FHc8t0asL052VCpTY7Wyen5k2Q/KCzvXYMc=;
 b=OjhefW1q0DJ/X2X0b+zkJb6c7BseXmdjFwE4xf7p9sr2+XHv3T8CE8vVzBUfyzgGHc
 zCL+6MBfN4mWP9EyHtbcWyxTi+oOb8O0V7rjkWZSaXGYUNTYJvBjKYO+Ty1Y4FxXLQ/G
 5XBVkiM4hUffOkKrG6JniWLjUWO9UlT5x0+bI4fNFM1CQBC8lPbgYzHst2SUfWGSUq7T
 SrMKyQsubeqF001aPIQMxkrAJ9Dhl8R9VCTxRpuPwcUmOeHEkTeN95ImaH6CUFg/j0l7
 jUmWGji9TEsT4IQ9gee9Be9utdbLRNqERjQfVmqWMiqvXjZuHLFWNMWcYfAdnkHJZOxL
 KMWA==
X-Forwarded-Encrypted: i=1;
 AL+hErHtId3Mx/DvYHbxiDoiKA7qw2V5mAmQsqZVodqPpBdFuv3FpK9XeBZsL6H2twGdUxw0FweDWCo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9A/9FuJnHpp08kLDaLQfgGuz16d3DgnG9LCL6siPkySRdN5/Wc
 RQlfRmCa4B15m2+PQP2QfKqTJn2sne7OAXkcVFzZ05JZrFgmqCuo3wbZw77wNWmlgxg=
X-Gm-Gg: AZFdTZfMDxdaXyOXoxaZvqD3qh70KVsefY2LgYUk1L0R3yq1CVN6mnk2/PnbG7TyPH4
 ASaryG0zQnQEnoKulbzHlQ/RZnLBc04gixXqBkTIp72z9oNp88yiZARdwURIjExjFVyTgP9X+Nu
 4Ax7yB5v3uQChme1U3TJj+KXZQuJPp7RZd7q6kIsbEMdQLVoRxgZs0TphC8vsGG0jHS3GoXjUb8
 qPen4zwd02fabY+ClMb5/zBhEkt63vfPdTUeMb1nRll1grHcaNvl7LIIYMFwJPJyw1WESYXzwiA
 8VjySKp+7KvNk+8SoBL2FBSo4OXKC0u6bDLLk6kRs1NkdjJdTEaRMtit3i3UFqZQqb8QLb4yHOZ
 y5kBTULaB37VqZ+carKHX36MvSM/QFDMXUDDj50Vk1bdLHx8dgb7KakK1Ej+ACcPkXFMEYlqzH8
 eFVv1eOOKHfhkY9XmnCEjgL9A3gIbc+WZVytTueIQC7rbfTJm1UUct004X4oRoM0ndfjAHKY/NR
 YXiD5AtR1VXIoEPsuyriGLb7Mza4gEIMSH65+uAnpEvSU1mGzkyJoBS7uKxJFB78VTq/t3paG06
 WsaPwpV0Rqj7E0GL1+xnlUw23X8EjkNy7XnkgEzchlAp8ohS4WfRvcORSKQbihHMJ8D3jG2YsY2
 Y/5f+kiGiYADPWhOhGxxPwZALG0hWABigWSnGqk5NANU+0jQ8fAs4DSiBGwYgSj4lHNjFRCFNEV
 wZdeOU2r/+c1cR+QMz0KyZDUNeJuUri2tn7DBtCATc9uyH6z8=
X-Received: by 2002:a05:6000:2489:b0:48e:2108:4d28 with SMTP id
 ffacd0b85a97d-4abb1baaa3emr87194420f8f.13.1796318381018; 
 Thu, 03 Dec 2026 09:19:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:40 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Tom Rini <trini@konsulko.com>,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Yao Zi <me@ziyao.cc>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 25/29] dts: support applying DT overlays to the control DT
 with OF_UPSTREAM
Date: Thu,  3 Dec 2026 18:18:10 +0100
Message-ID: <20261203171852.62649-26-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend to OF_UPSTREAM the support for building the control DT by
applying DT overlays to a base DT, so far available for the DTs in
arch/$(ARCH)/dts only. The upstream DT overlays to apply are listed in
CONFIG_OF_UPSTREAM_CONTROL_DT_OVERLAYS.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Tom Rini <trini@konsulko.com>

---

(no changes since v3)

Changes in v3:
- Add Reviewed-by tag

Changes in v2:
- New patch

 dts/Kconfig          | 10 ++++++++++
 dts/Makefile         |  2 ++
 scripts/Makefile.dts |  7 +++++++
 3 files changed, 19 insertions(+)

diff --git a/dts/Kconfig b/dts/Kconfig
index a2973ef40860..f8cc3b26b10f 100644
--- a/dts/Kconfig
+++ b/dts/Kconfig
@@ -137,6 +137,16 @@ config OF_UPSTREAM_VENDOR
 	help
 	  Select the vendor to build all devicetree files for.
 
+config OF_UPSTREAM_CONTROL_DT_OVERLAYS
+	string "List of upstream device tree overlays to apply for DT control"
+	depends on OF_UPSTREAM
+	help
+	  This option specifies a list of device tree overlays to apply at
+	  build time to the device tree used for DT control, so that the
+	  board can select at run-time the hardware they describe. This is
+	  a list of device tree overlays (without the .dtbo suffix)
+	  separated by <space>.
+
 config OF_UPSTREAM_INCLUDE_LOCAL_FALLBACK_DTBOS
 	bool "Build local DTBOs as fallback for DTBOs missing upstream"
 	default n
diff --git a/dts/Makefile b/dts/Makefile
index befc6de18056..3fee5a0515c0 100644
--- a/dts/Makefile
+++ b/dts/Makefile
@@ -32,6 +32,8 @@ endif
 
 ifneq ($(EXT_DTB),)
 DTB := $(EXT_DTB)
+else ifneq ($(subst ",,$(CONFIG_OF_UPSTREAM_CONTROL_DT_OVERLAYS)),)
+DTB := $(dt_dir)/$(DEVICE_TREE)-overlays.dtb
 else
 DTB := $(dt_dir)/$(DEVICE_TREE).dtb
 endif
diff --git a/scripts/Makefile.dts b/scripts/Makefile.dts
index 3871a4ad4123..5067f6ea2daf 100644
--- a/scripts/Makefile.dts
+++ b/scripts/Makefile.dts
@@ -16,6 +16,13 @@ dtb-y += $(subst $(dt_dir)/,,$(dtb-vendor_dts))
 
 endif
 
+ifneq ($(subst ",,$(CONFIG_OF_UPSTREAM_CONTROL_DT_OVERLAYS)),)
+control-dt := $(if $(DEVICE_TREE),$(DEVICE_TREE),$(subst ",,$(CONFIG_DEFAULT_DEVICE_TREE)))
+$(control-dt)-overlays-dtbs := $(control-dt).dtb \
+	$(patsubst %,%.dtbo,$(subst ",,$(CONFIG_OF_UPSTREAM_CONTROL_DT_OVERLAYS)))
+dtb-y += $(control-dt)-overlays.dtb
+endif
+
 ifneq ($(CONFIG_SYS_DTC_PAD_BYTES),0)
 DTC_FLAGS += -p $(CONFIG_SYS_DTC_PAD_BYTES)
 endif
-- 
2.43.0

