Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD988606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 07:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GHAemauo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZxjzbDZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B743605DF;
	Fri, 25 Dec 2026 07:53:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SyeIf7iTAwFz; Fri, 25 Dec 2026 07:53:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9FAF360A7B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798185203;
	b=jldQzGAgYMoLDJnLH8d3paSRtAr6I0wKVC9IN5r15VQUithusXibdl7Wx+GGhFC7NqKO
	 CHOu5e/Q8kk2+48a1T6WsC0o2PjvdQM/HGvcZVmSL3km6PaRpjoT1NXF5exT3js9MlXMf
	 UTVg/qlPbwLXet4sY4/6idkndj+Sdh2ONGhP0jg8S7IcspVUNbFMzmtoEJ84vmyeOumZN
	 insTn87JjeL71MGrBUiCfxjhc0FZikywCeIC4HRP0Zd5xm9+i99qKpNx1v6KhOy7cIiLg
	 u6wcHypU7wDxpVTfOjGjrKsiM9pLEfiqCm9A9DJKDBEX6hijFbRqWiXtXu9fK/zLDww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798185203;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wDKowim4+IJBgUuZhGtKt1GRQJ0tegsZzABPK5NNftQ=;
	b=dhczAUlPUSEZCbeIMl7Hd2ksvr/spdony51Mnmr2cIJ6xB2BXovF8M2gXUY9ynanIWAx
	 S3vUevzl9kDpkjw1RxZ6K69q64PA4F2b/CnZ7u7F3+avLjMi72TegKcfHGJk21BggptPv
	 umJrRa/OS+MNe4VRi7Z/gLWdgO6JyBA5vDJzKNCikfNyq3SrFzqcLKjujCT9r5gTiE2ac
	 iC+E1x+qf0dthlRp84E+DOSj7YNprtQ9BIZFYpY9FxWD9NQESmzl9x6c/cmyNOqumlJBo
	 SrtZVWoBZy8amPwszB3kG+yqJPbpmDp8/PB7/I74WK/A23d3f8FfpTJtHML0qw4vyjA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZxjzbDZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798185203;
	bh=wDKowim4+IJBgUuZhGtKt1GRQJ0tegsZzABPK5NNftQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GHAemauorzHfWmxUwc4+dKg62ZRgpKAqKPi16xClw/0ts4pI7MAZqa6a7bUs7I/Q8
	 r68CoZnfJCVHF6rc1WGjUHzZZt8jTnCuDvKwGnf7eXktGJFe7bT+v9Gv7TVcmhAo3J
	 /83noWiQwlVbewH/3tf46uw+VS3PXb6WocUwy5g6SQzpypQeqsuhZI6ma7l9QEbHmc
	 7k6P+e4n59Ov8IcDQihwn04gLuG9uLqlboeRnJTGv/GtApp4v7lTlPFU7+3vUhGRCa
	 Zs+reYZODo5L7hBX5hZso4Wqpv8Unq1dZb8QfQHZzeoSfl8RHPCvgcIKuXcWPTnKNZ
	 FmgUWXef4+Vzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9FAF360A7B;
	Fri, 25 Dec 2026 07:53:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6AF65D3
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5BC3D60A7B
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SYG0F1UcKatq for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 07:53:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B51E0605DF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=bZxjzbDZ
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B51E0605DF
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 336FC43EF5;
 Fri, 25 Dec 2026 07:53:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7D121F000D9;
 Fri, 25 Dec 2026 07:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798185199;
 bh=wDKowim4+IJBgUuZhGtKt1GRQJ0tegsZzABPK5NNftQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=bZxjzbDZm/At90XtBo8almnW4MFq3Tvl5X/6vRdps02RX7l03b06FNCJfHIGSr1hS
 RYXl45gUUrbYDSxtXU3lQc5BA2ihmxJ+ZtV79H8Dq0BeQXyaBG6q4Gv7Bc2u8hgoBi
 DuEWD01N1RrD5gFvky/UB8IKptjdeepHYeNlowpJ9WSkIbO/X4pQLX6D2CxQ8+8FTs
 WahlmINO1sLKHBLvmid7zbTmnAx7dDQkKVV6mJjFHhbhyVnnLlWiMKfiv+QbBzRsfF
 usEWpv5aUpADH3IRItgfDWdm2t/vAX/p3IaS2XZpR1f9NuZipSZgc+Wob1k9NNj4Ky
 9/kHrmVXVIntQ==
From: Yixun Lan <dlan@kernel.org>
Date: Fri, 25 Dec 2026 15:52:29 +0800
Subject: [PATCH 3/6] configs: spacemit: reorder via savedefconfig
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-05-spacemit-sdhci-com260-v1-3-76fd472c3536@kernel.org>
References: <20261225-05-spacemit-sdhci-com260-v1-0-76fd472c3536@kernel.org>
In-Reply-To: <20261225-05-spacemit-sdhci-com260-v1-0-76fd472c3536@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: Yao Zi <me@ziyao.cc>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Julien Stephan <jstephan@baylibre.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=938; i=dlan@kernel.org;
 h=from:subject:message-id; bh=SE7I+8ehgrSNFIYSNZHAgk/CVrsdjiMMPy2HowonWXk=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrLiDYYvtQST7MMStjRVjuQc9itf9gTWifWVC/O
 VfDW6UjNUGJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCay4g2BsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2RIg//Wn7/QOIi95SgyS+iR2Xo6gg76m++CjU5xW7+Hc5B8kWMFuZuIRwUq
 sVsfl+tuc+jPPzoIJ84pVRsKnyeNPZAo5IYHSv3NbKbAdWQtmXHKPQorpkXVFzJ93OtUslLn2K+
 xuUL52pOU3E5y1zRyC0MFVd/iyFh106NxaZFQZLpZcoTLmhbEEr3BvKMm58ds6EXPWebDF9+Q/j
 nrAcVMG1hIZpClqSq4L72g8k3JpsVGc1MieUlIEmznbBKa9xH/ASqfCqNVsSCH9JeyQHkSEo6/3
 L/SIaUf0BAB1SU4TF9Nv+XItALTE3H+5fcyQh1JzpK8chGHq2pUeQyI7SuyqjBGsEBPU9PZE1i0
 qO4ZNYvPywKrN6tPojehVIs/TAq7FJwZF3v0RCcY3RYKtIDsv3mQgc+G3a/M/7XlXF/kNN81Q4q
 QcYW2Q6RvXA2Lcww5LbHZJ16EKGNA1sEFy3zEUxOlQ2bmMfIVAoOlcV8+3mMKed5NP8clwfa4Zi
 seWIdereXVpuwr9cTAkg5Q6Ks0WOcHFrdveeGOu4+z2OeZwaiR6Ptm3762pA04VRT+NVOlkMN8B
 1wlJMZSiwbNCJin3LcMKv4SAUcVq6rusA2JazcqUAzieFe//KSCs4N0MU5K78ELU1e5K3k2t7Bc
 Otgq+NXPNPYkuFppjZc12pOYdnHTPc=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No function changed, simply sort with "make savedefconfig" command.

Signed-off-by: Yixun Lan <dlan@kernel.org>

---
 Just want to cleanup unncessary changes before follow-up patches.
---
 configs/spacemit_k3_defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index cc4d3c3f6a1..9cd84fa9492 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -7,11 +7,11 @@ CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x102300000
 CONFIG_ENV_SIZE=0x10000
 CONFIG_ENV_OFFSET=0xa0000
 CONFIG_DM_GPIO=y
+CONFIG_SPL_TEXT_BASE=0xc0801000
 CONFIG_SPL_DM_SPI=y
 CONFIG_DEFAULT_DEVICE_TREE="spacemit/k3-pico-itx"
 CONFIG_SPL_SYS_MALLOC_F_LEN=0x20000
 CONFIG_SPL_STACK=0xc0880000
-CONFIG_SPL_TEXT_BASE=0xc0801000
 CONFIG_SPL_BSS_START_ADDR=0xc0851000
 CONFIG_SPL_BSS_MAX_SIZE=0x1000
 CONFIG_SYS_BOOTM_LEN=0xa000000

-- 
2.56.1

