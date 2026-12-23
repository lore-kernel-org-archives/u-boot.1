Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC0A606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=x81ts350;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ua6am4N6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 25A1340BAB;
	Wed, 23 Dec 2026 20:14:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HZZ3fGyCBTQy; Wed, 23 Dec 2026 20:14:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3AC3E40BD0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798056874;
	b=U3RyuypkoUnht0Y41tGzsbQcYiwF0GpfPtr3qTkdAdVhKTb0FwW64C29w/VkRk0yRR47
	 xMV4+euZFZY0CU1t8EvF7ZzirhAO96dmdPXys+HsHV24qS93juZV1c14GAq3h2ZexPzZX
	 rxBmD5WR5ScYn127gwg+10QZsUQPcnvv1VN3V7g3xi/6GECCpPclKij2JDiaQ3XCmtNlK
	 GOlPh3ILs31jLznrKaMuG/mHb6suHMcm7Etqk4GpIhiNidMlwx/eg3x6guUP23FECudBz
	 zAwjeYQ41zBP8V4TubTrjDxdj5fdfbYslXWJglH7V3MqCy7WiRuc3gvg/pN7i+vzmlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798056874;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=jsYRcRJr0aTETgC9gihp6m930yWytSwtddY782Mwz08=;
	b=FDTDAezVXpvn4hqxsf3iTq26Y9GNIa3HFiqhO2WkcWN7URfPGYs4splE5M56Lv1wde2I
	 X4oGFkRcfGIDBhAgsjT80hQUAz9H0VJ2+h3ULvakR23ytJsv/oej79M3FirIq50Xzd8Pt
	 DMF1UTlRZAmlGEDzUDhkP/kJwusQ+gmyenzDsTsYbqy4LMr6JrC8hYissOc92h+KBROwg
	 J0O7ntAjvXufPIAv9YJgrxHVooriYdYBoIIECbHYVl30TzQ2Jz3YCU77RlNrqVp1gv9s0
	 9psr/HhPUjL3K2O/hESY10vd/Z12R2RMYOu3u9+YTd88Q3Xo/LSq1S84EfbfNWZ8dng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798056874;
	bh=jsYRcRJr0aTETgC9gihp6m930yWytSwtddY782Mwz08=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=x81ts350gS5hPkvLEUuUl1WrzLX9wtp+Cuq6fDtyhxSnP9EUE1GG58bfZNb6dt49C
	 5OMtp8BuKWWKjfHOoB3//0bFoGac38o95dOm1tT4Q3w5NjV+Zw8eujKaiLTohBXUtA
	 YrVFOkycTS+S5ti1iKr3m7+SfDMPySXkl4ezLT9n0Ts5OtaMoBQNMrOaaxwOeciuDH
	 47e8Wm4CtCIpoG4k+wz2nWq0kG3Ij4dRoGI0X3ufMDpUE8bGOcB2JCKJ6tXaE4Tj78
	 3/6fp10PYUIqEl3CYdfxiPG4gBbB27ukbDtYSqWFCgw8lVIlWlR4WgaXr5F5Ose3tc
	 YbPJbSlKVKeTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3AC3E40BD0;
	Wed, 23 Dec 2026 20:14:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E28D1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6400B80FB9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pslxGYsBNEGL for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 19:56:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 940FD80FAE
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+jerome.berclaz.proton.me@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Ua6am4N6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 940FD80FAE
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4D11E44D42;
 Wed, 23 Dec 2026 19:56:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B4BF51F000DB;
 Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798055805;
 bh=jsYRcRJr0aTETgC9gihp6m930yWytSwtddY782Mwz08=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Ua6am4N60Ry3GnE/M68oVBN6cc9KX/pU1fwiZ/IACJqnhVXGO99a+0Ma6v24WX2fi
 fw0dMqqJ32BoO4PZyVhEgEXlR+xxnhMz64apHseSwIPFVsAN5UzFOBUa7O5mqQ520m
 890eDLHsikCBKzTDJrd4XBYMwUIluw9/8kjUZErAvFn/Qf1pBaev5DFQVo0CYgAIvA
 deY+/oojWH0H0vn1pVZTtA98keF9qsQ8DURxdPq2b6PW5ybXLMznNM1xer4kHDPXe0
 fvV0heinuRm5v9FeMorF0SRbHGeW0MoDACaYi0Dl6t9x3nO8EyzrzgO2O/i8avgNi4
 WowaLQTWn9DRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3ED4157140;
 Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 11:55:39 -0800
Subject: [PATCH 7/8] ARM: tegra: pass the LP0 warm boot code to Linux
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-tegra-lp0-v1-7-635d7889fcad@proton.me>
References: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
In-Reply-To: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
To: u-boot@lists.u-boot-project.org, Ion Agorria <ion@agorria.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thierry Reding <treding@nvidia.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Peter Geis <pgwipeout@gmail.com>, Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5345;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=gFuhZB/15Y4KNlhDQ5LzK8JdZO9CnvaZLaZamj1OnZU=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNk66uUhXzXKxJjuf9JaybWJ62fNv3u3JW0OHdP72fXt4
 WkBk1mPOkpZGMS4GGTFFFlYGwxT559gCyjUn3cIZg4rE8gQBi5OAZjIs02MDPfD883SuIovLRKZ
 ul/nRGSsVMfPhX2Hv1Ukvn9T9szkWjDDfwe19MkdS34V39xn1yW4flu3Y4D59ztGm/6fkrj9ujz
 nHjcA
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 20:14:26 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: jerome.berclaz@proton.me
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jerome Berclaz <jerome.berclaz@proton.me>

Linux enters LP0 only if the PMC node has "nvidia,lp0-vec", the address
and size of the warm boot code, and falls back to LP1 otherwise. When
TEGRA_LP0 is enabled and the warm boot code was prepared, add the
property to the PMC node of the running SoC, and reserve its memory so
that Linux leaves it alone.

The Tegra20 and Tegra30 warm boot code record the address and size of
the prepared code for this. On Tegra20 the kernel gets the property in
addition to the lp0_vec= argument on its command line.

Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 arch/arm/include/asm/arch-tegra/warmboot.h |  5 +++
 arch/arm/mach-tegra/dt-setup.c             | 68 ++++++++++++++++++++++++++++++
 arch/arm/mach-tegra/tegra20/warmboot.c     |  5 +++
 arch/arm/mach-tegra/tegra30/warmboot.c     | 16 ++++---
 4 files changed, 88 insertions(+), 6 deletions(-)

diff --git a/arch/arm/include/asm/arch-tegra/warmboot.h b/arch/arm/include/asm/arch-tegra/warmboot.h
index 4352f1dc5..fc90af85c 100644
--- a/arch/arm/include/asm/arch-tegra/warmboot.h
+++ b/arch/arm/include/asm/arch-tegra/warmboot.h
@@ -119,6 +119,11 @@ union scratch3_reg {
 int warmboot_save_sdram_params(void);
 
 int warmboot_prepare_code(u32 seg_address, u32 seg_length);
+
+/* set by warmboot_prepare_code() on success, for the kernel DT */
+extern u32 warmboot_code_addr;
+extern u32 warmboot_code_size;
+
 void wb_start(void);	/* Start of WB assembly code */
 void wb_end(void);	/* End of WB assembly code */
 
diff --git a/arch/arm/mach-tegra/dt-setup.c b/arch/arm/mach-tegra/dt-setup.c
index 5ec8e386c..b17734fc4 100644
--- a/arch/arm/mach-tegra/dt-setup.c
+++ b/arch/arm/mach-tegra/dt-setup.c
@@ -7,10 +7,75 @@
 #include <fdtdec.h>
 #include <fdt_simplefb.h>
 #include <fdt_support.h>
+#include <log.h>
 #include <stdlib.h>
 #include <linux/if_ether.h>
+#include <asm/arch-tegra/ap.h>
 #include <asm/arch-tegra/cboot.h>
+#include <asm/arch-tegra/gp_padctrl.h>
 #include <asm/arch-tegra/gpu.h>
+#include <asm/arch-tegra/warmboot.h>
+
+/*
+ * Tell Linux where the LP0 warm boot code is ("nvidia,lp0-vec" in the PMC
+ * node) and keep that memory away from it. Nothing is added if the code
+ * could not be prepared, so the kernel cannot select LP0 then.
+ */
+u32 warmboot_code_addr;
+u32 warmboot_code_size;
+
+static void ft_lp0_vec_setup(void *blob)
+{
+	const char *compatible;
+	fdt32_t vec[2];
+	int node, ret;
+
+	if (!warmboot_code_addr)
+		return;
+
+	switch (tegra_get_chip()) {
+	case CHIPID_TEGRA20:
+		compatible = "nvidia,tegra20-pmc";
+		break;
+
+	case CHIPID_TEGRA30:
+		compatible = "nvidia,tegra30-pmc";
+		break;
+
+	case CHIPID_TEGRA114:
+		compatible = "nvidia,tegra114-pmc";
+		break;
+
+	case CHIPID_TEGRA124:
+		compatible = "nvidia,tegra124-pmc";
+		break;
+
+	case CHIPID_TEGRA210:
+		compatible = "nvidia,tegra210-pmc";
+		break;
+
+	default:
+		return;
+	}
+
+	node = fdt_node_offset_by_compatible(blob, -1, compatible);
+	if (node < 0) {
+		log_warning("LP0: no PMC node in the kernel DT\n");
+		return;
+	}
+
+	ret = fdt_add_mem_rsv(blob, warmboot_code_addr, warmboot_code_size);
+	if (ret) {
+		log_err("LP0: cannot reserve the warm boot code: %s\n", fdt_strerror(ret));
+		return;
+	}
+
+	vec[0] = cpu_to_fdt32(warmboot_code_addr);
+	vec[1] = cpu_to_fdt32(warmboot_code_size);
+	ret = fdt_setprop(blob, node, "nvidia,lp0-vec", vec, sizeof(vec));
+	if (ret)
+		log_err("LP0: cannot set nvidia,lp0-vec: %s\n", fdt_strerror(ret));
+}
 
 /*
  * This function is called right before the kernel is booted. "blob" is the
@@ -44,6 +109,9 @@ int ft_system_setup(void *blob, struct bd_info *bd)
 		fdt_simplefb_enable_and_mem_rsv(blob);
 	}
 
+	if (IS_ENABLED(CONFIG_TEGRA_LP0))
+		ft_lp0_vec_setup(blob);
+
 	return 0;
 }
 
diff --git a/arch/arm/mach-tegra/tegra20/warmboot.c b/arch/arm/mach-tegra/tegra20/warmboot.c
index 4e50c2ece..1a235f566 100644
--- a/arch/arm/mach-tegra/tegra20/warmboot.c
+++ b/arch/arm/mach-tegra/tegra20/warmboot.c
@@ -604,6 +604,11 @@ int warmboot_prepare_code(u32 seg_address, u32 seg_length)
 	if (is_signed)
 		err = sign_wb_code(seg_address, dst_header->length_insecure);
 
+	if (!err) {
+		warmboot_code_addr = seg_address;
+		warmboot_code_size = seg_length;
+	}
+
 fail:
 	if (err)
 		printf("Warning: warmboot code copy failed (error=%d)\n", err);
diff --git a/arch/arm/mach-tegra/tegra30/warmboot.c b/arch/arm/mach-tegra/tegra30/warmboot.c
index 99087cb1f..f40e66993 100644
--- a/arch/arm/mach-tegra/tegra30/warmboot.c
+++ b/arch/arm/mach-tegra/tegra30/warmboot.c
@@ -759,12 +759,16 @@ int warmboot_prepare_code(u32 seg_address, u32 seg_length)
 		err = sign_wb_code(seg_address, dst_header->length_insecure);
 
 fail:
-	if (err)
+	if (err) {
 		log_warning("LP0: cannot prepare the warm boot code: %d\n", err);
-	else
-		log_info("LP0: warm boot code at 0x%08x, %s\n", seg_address,
-			 is_encrypted ? "encrypted and signed" :
-			 is_signed ? "signed" : "plain");
+		return err;
+	}
 
-	return err;
+	warmboot_code_addr = seg_address;
+	warmboot_code_size = seg_length;
+	log_info("LP0: warm boot code at 0x%08x, %s\n", seg_address,
+		 is_encrypted ? "encrypted and signed" :
+		 is_signed ? "signed" : "plain");
+
+	return 0;
 }

-- 
2.53.0


