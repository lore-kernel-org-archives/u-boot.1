Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694BD606A32F
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I0MTbbii;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QJNhGyaD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 424DE861B0;
	Thu,  3 Dec 2026 17:20:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qEMwkmjSyGyb; Thu,  3 Dec 2026 17:19:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2808C8679E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318399;
	b=Og6twLkWdTk5HncJb+kzctmdcHw2ZAwfvjt7t0gT+a/2Z6S+7W63fR300mBwSBA0EncE
	 3HwAy8eK+Qp49bUumqzT3VQjvbNTyLNFKW2fbngqv+6yhPcLC/IaZBmqCcGlK/oQG6Kvz
	 HZi/ykfIv7zokwGnYMHUMkqFOP/X5RdiLIm/jMFPiSzn1fOvQ7Xq7PzX5Quqd3fDH8Z3u
	 ddfnGFvSwbcEU0ihmS+UQZAIY6NhtvR5M6FG8bg58ztJJ0PSDuu5Vcbat2voqYUw0UKCN
	 OlWIVCRANVLyKuzHuEO2xmVcNkXQJkgvQPoIqhz0Govog9qzxG+YTEMDPA6R4WVxQGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318399;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lEY710OvZatuiQ88Rqbe3DFeYmoAL+mpbywTTyVyuTQ=;
	b=AbS03w0ao3Ly9yq7bfRkTJJlHY7xlNgzL+bzi+iEdjY125qW/Z7c+p/8NpHtBpoMwyMB
	 7e9SgDbf0sj60h7ZpDA5DDMfuVGksyGPlmwPqYZkoQUqDahO346U40XnVyVfzUkAN2xPK
	 ZYs8fiQGbwn2IOz+ki3T8IOvDJL9NOUTq+wssB1B5PxxdApehdY3lUJQx40rLUZW7Ys3P
	 iSxnUfcPPvXdiGkOaxAhYuo9rvYypqJAyfT/NpY7ju7wtxAGX5H3Fx/Qyni0ti+e6hhm2
	 R8uvY+yzNTsMR1Ot7ZG5C011QAj2N460LMY/k7CcaAzRB4yeiB4jCREU8NBTyDh4UAA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318399;
	bh=lEY710OvZatuiQ88Rqbe3DFeYmoAL+mpbywTTyVyuTQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I0MTbbiiUEgASv9EQLxO0dRb0q5X+QPGzyDgMdRSIhuAw9fKSCEjfZNddvMgSlfjX
	 o82BfyHLz2e5rc3CEDi/n6f9F0igrFX6SZ6B1RytVkLedx2pE+rjLmEXJgZZygWim1
	 L9xvyoSAsIx23v186XFyG4DKBHnQ2AzJNgdhm3/QXzatCJ3N7Sw2X+gyb06QBk/ZiW
	 pTyOG9Z1aytLE85H9SzPU7KAfm2wBn/EIaCWASvUu+7cvn1o+P4xqvHfw4do62ypqS
	 K4arjR50hd0t6DaIouFERNgH5qcyvZJdUjrIatL4Kl3T5vG6uoq5OS4M5oNa0Q/QbZ
	 /JLKSHOHUVq3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2808C8679E;
	Thu,  3 Dec 2026 17:19:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C86C3DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6EB8940346
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2t6y1Ujlhp6g for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6ACA840344
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=QJNhGyaD
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6ACA840344
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:34 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4a358881793so70430f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318373; x=1796923173;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lEY710OvZatuiQ88Rqbe3DFeYmoAL+mpbywTTyVyuTQ=;
 b=QJNhGyaDdv94XHQeqIkLTMcWTuT/UTx8etl1poWx3pxlv+4ST2yJsAdtr/8s1dvL+l
 WwKWlh1cTT1m3I0SsW6360Iwa8bJ+b4enR859dBvgXGs5vU1TMRhPDll/5mOmxpreVUC
 qE6R8dpL0XnrpqllwGP3w4V9E3VZ1e3E1n6F0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318373; x=1796923173;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lEY710OvZatuiQ88Rqbe3DFeYmoAL+mpbywTTyVyuTQ=;
 b=TKvH7dihUHFbmqbALR4f5qKiklh11ayWxC3IXDYf8RtH9koTaxi00f4xwTXTNmqtD0
 0nhr1ugjQ3XDfn/NTauujawfb7NQCKLlDyqUzHIGOKCFGCMHrwLfi28YxcoeAFbxItDC
 7imU1BUOzblpfY5MMe45Wy5pDTzY0p8RCyYA2kuFk6QDlNZFP8z/gzqwbbM67fifQSnI
 BJTWYagrhYVWizLglqxQY7QICUd2BWK4Xs15LknZiGGg+wZNCVWR/2uCFqBJAGew+HjI
 HTjSf0V5K2G/0/lT9bT/Mwk//dC3Oijh1YE5aJhiwqnP/AL7CpxrESauH0tN/mx/AJNO
 bctA==
X-Forwarded-Encrypted: i=1;
 AL+hErFFAwbAMGrwXHZ3P0y0FEi83kkJXXUbtmkJA6pxC5o3INT22tLFyipyWRc9+2PhgX2/8c2bb1k=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/b7BccsezqTYBIIhdWBQEkgrOsDt3ouNXDZl0VZDp/PZejrZCf
 nBhNA2CuQdn5iK9zMVGUfnpf2Ye5it+OenHO9kGIEJBgxrXb67o4vA5cd6U0vnR6cGQ=
X-Gm-Gg: AZFdTZdF5mw8rSGhncopvCl0wSHqwFOLKwaMVB3z1bIeyKRml/44Imp6+CjSKoUOx09
 tzJ1M4yKVLc5i2zjIiOYVr/C/FlbjnuVtJSjI33kqwwGhC+CFDzJ3xB6iJIQ1eussfN2JXYt5IY
 HObPImtFw70Oukeshb52Pq9lySXFe7erNqBVNSN0ZX6p7TItEFR5QKscSUi+PTnAC+RYYtIKpVt
 SPMeyCibMIFE2RwXQ9vdbGdLKA8z+0+3iD+33d2hubWUYcbIHbD9KVlR+Z4eFwy2S73DbtCzzyr
 FCJCAhMhLml+ekvGUlsCDnwVqBJhFWcHX3HwW2uWHt8l70BrP8HT4YoGJcP9Uyh4uloQZlL5XSp
 LaSpEv5spLnDuUrLPue/dQtr3Czp5C6IeUlfD6EcZiLCK+/NK/x95Hb0XiUm2j5yR79LXgwLzXi
 LlHQQmG5jljVMsW/CLXthP2o2AKUn7LcgmLb12mjkUraXe5rGaaWpd2vm+e9+/sK0kHozwGzfNg
 BcIV/UtBvHSdMaqxzOceZ6Jy23BdG3OutaxALNXVgWaBf4GzxfCroyLYJjqAD2my772AeIy77B3
 exi1bgA2A6JDM56nTVFFa94mGV2abVj15aR/wKOYFCUCW46ozZd1/LNPeaTPot4Io2rOFkw+XVR
 c+ZMYF0RrmY/2xbNm+LkzWX0Nyyz4TAw3NcOGn8PHFFCicmI+RhzeumHOToPwT/5cl2zv9xUxSM
 LvE7rzQe4vbWXml/lzImRWdSGmMQ==
X-Received: by 2002:a5d:64c4:0:b0:48e:7b12:ac9f with SMTP id
 ffacd0b85a97d-4abb5fa17f2mr92154839f8f.40.1796318373271; 
 Thu, 03 Dec 2026 09:19:33 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:32 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH v4 20/29] arm: stm32mp: move FWU multi-bank support to SoC code
Date: Thu,  3 Dec 2026 18:18:05 +0100
Message-ID: <20261203171852.62649-21-dario.binacchi@amarulasolutions.com>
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

The FWU multi-bank support, i.e. the boot index read from the TAMP
backup register and the selection of the partitions of the booted bank,
only depends on the SoC and the TF-A, so it is not specific to the
STMicroelectronics boards.

Move it from board/st/common to the SoC code, renaming it to fwu.c as
the stm32mp_ prefix is redundant there, so that other vendor boards can
use it too.

No functional change intended.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

---

(no changes since v3)

Changes in v3:
- Add Reviewed-by tag

 arch/arm/mach-stm32mp/Makefile                               | 1 +
 board/st/common/stm32mp_fwu.c => arch/arm/mach-stm32mp/fwu.c | 0
 board/st/common/Makefile                                     | 1 -
 3 files changed, 1 insertion(+), 1 deletion(-)
 rename board/st/common/stm32mp_fwu.c => arch/arm/mach-stm32mp/fwu.c (100%)

diff --git a/arch/arm/mach-stm32mp/Makefile b/arch/arm/mach-stm32mp/Makefile
index 853469f3c503..e22207465658 100644
--- a/arch/arm/mach-stm32mp/Makefile
+++ b/arch/arm/mach-stm32mp/Makefile
@@ -22,4 +22,5 @@ ifndef CONFIG_XPL_BUILD
 obj-y += cmd_stm32prog/
 obj-$(CONFIG_CMD_STM32KEY) += cmd_stm32key.o
 obj-$(CONFIG_TFABOOT) += boot_params.o
+obj-$(CONFIG_FWU_MULTI_BANK_UPDATE) += fwu.o
 endif
diff --git a/board/st/common/stm32mp_fwu.c b/arch/arm/mach-stm32mp/fwu.c
similarity index 100%
rename from board/st/common/stm32mp_fwu.c
rename to arch/arm/mach-stm32mp/fwu.c
diff --git a/board/st/common/Makefile b/board/st/common/Makefile
index 36dfaddfa0eb..122b13c3aa8d 100644
--- a/board/st/common/Makefile
+++ b/board/st/common/Makefile
@@ -9,7 +9,6 @@ obj-$(CONFIG_PMIC_STPMIC1) += stpmic1.o
 ifeq ($(CONFIG_ARCH_STM32MP),y)
 obj-$(CONFIG_SET_DFU_ALT_INFO) += stm32mp_dfu.o
 obj-$(CONFIG_$(PHASE_)DFU_VIRT) += stm32mp_dfu_virt.o
-obj-$(CONFIG_FWU_MULTI_BANK_UPDATE) += stm32mp_fwu.o
 endif
 
 obj-$(CONFIG_TYPEC_STUSB160X) += stusb160x.o
-- 
2.43.0

