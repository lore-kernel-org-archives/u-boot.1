Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F02606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RK4XVXwc;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=faaGU7se
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8508240A98;
	Thu,  3 Dec 2026 23:27:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TRGYPfyZULYY; Thu,  3 Dec 2026 23:27:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D9FD740D4C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796340421;
	b=anxaiFX8NdZzE0JuWIpSKTgApd9H2iPYlLmB8LkZCLITaZR7tSUg33XrISjJLeSLeLF6
	 AK3rl9jNQW+BhzCguE9PWsLKB3ik38k+qSTYsGH9f5DkJtX5A6NpfBhZ11g3D0HdBLTT4
	 tNrc3tal9jXnLxPw6Pr7cEeggnrq5/2pXFlfeiCqG3Ie0Aq77xhNb7IzhXgCKl/i9WTvm
	 Q+m7JlpDr4b7KEw3jHc4NnSWgXb3e5M6W1kPsV6XC3TM7BCw6Ab47qM+LlXn3oL8/euGp
	 FxKHIRwGRMb5crc9IuidypMMSbXJyMUyR/3oQT/eBhpHpSZlw1ajjdgAJuccVbPSF1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796340421;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PV27ReepR1CShGWlyMtICYg3tYV5ejexkQCbbqSQO3I=;
	b=hok3ARqUoHQvZcuqalR8KV81becd3HghChwbjUL1kXLIqRpdhqgv9mkHdExzvylj7HkG
	 tdAZNpBHinPOzlGmBooeeZvzjbACqOsoVYeFrkC8+wiGZ5KA1/9iygfiszJ8JcS3JNBBR
	 ZiyKYCMu58Ywbw+xHz3PPXFs3fwCEfT0c3Mn46ZGuv4Txy7GWmiQicKDIWoTXCqGEFUJo
	 i/nKB+lgteVJdLnqCVzTdaGQI5d/yWWEJYC7rCiBwclMvEsvPNTbejlFREYAlXEkuYgnl
	 QHaKwSKdy4ihQVTGBIkpNAKuSteTjmHx0bNvlYUg9gZMCjkGhyrI4hkpugpdn8ROmsw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=faaGU7se;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796340421;
	bh=PV27ReepR1CShGWlyMtICYg3tYV5ejexkQCbbqSQO3I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RK4XVXwcpspL/K+Uwllom/XkxUfW2chs7E4V0Q6ho0TAuVQAzXl9N6dRdZWsBk2lO
	 GzvxXEJX4cl1Cx4OfH39cjYAq33JjZ2Yy0ti85ljr1idSEnKm4g52TSecAuKvWoiE2
	 TqPLBhTK27w6tcf2aBavsoLHpXR8vfXte36qGu9XPyyrr/LcIb3YAVzNGqJv2dgtKi
	 2ouhGPgFuh2DfN3Mn33547Isg5S6KqaHp6E6vsQ3OcEu4qiy05xxWI4HUT27dFPB18
	 JJnsif2pe3Vb1h01h24MQ+szHOLAm//SJ8c+30clfGe31fK39EdWTbajyXdAPO1iIV
	 YPQ9c9b8tZCKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9FD740D4C;
	Thu,  3 Dec 2026 23:27:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A791236A
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:26:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8DCFD40D4C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:26:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zUxda0hYBetd for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:26:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5FE0B40A98
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=faaGU7se
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5FE0B40A98
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:26:56 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-862df509d48so273490a34.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796340416; x=1796945216;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PV27ReepR1CShGWlyMtICYg3tYV5ejexkQCbbqSQO3I=;
 b=faaGU7seeGLXBR95glZF4YrimU7GTF3BQgN+3D/+V5DPafg6z9Rk3uzjHbSXy0bT3Z
 aOmWs+Fh4mIohcqGWmlvhbbTZg0OoJQKLC9WPz6yU1vYqEF/LWf7lDEeJMwtHf0Xd0vT
 Ql14sF9IAXx8wJqYL0UQ7zaFu47BxFcaJ+b/ZwaFOudJTi187l234TbxdzD9RRQZF/xD
 KKCK0pIlcR8ey6OqMHrs7bUT9XMhX2hFEAJ+pkt83dclqDMQEvsS7TqAHpO9pqV6cnF0
 ntc+SokbmybZdzNal9Tv6pdeY4pVLB1WN2GjQClF8J+Xikm3wBsiGdNnjvZDgRMdFhIi
 c+Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340416; x=1796945216;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PV27ReepR1CShGWlyMtICYg3tYV5ejexkQCbbqSQO3I=;
 b=xSOU0u2mfaxoXIW90PSwwiA24vc16s9oZC5M/fTATVF6f7hivDnWhYLRqHAZKKgn8j
 3thJ59V8BB/pJkCYe53lAFFKiW9L7/TOu9l7aSACQxkiad+hVjgtcPdFmxbNosZat1oD
 fXCrHTGHaIMsIIQcxsqoBNocWZ3fIg2WP5l/5XejyQxwAqPhd/7FlAqtEfRZpnK0O5ln
 jC0YV6IVfXY90ZWBGaiW1xJhCkCzPOKVX4Ur/yj8rp861NxhSip+ujYDtVVI69/z1CGD
 gaMAWKSfhKbvuTBopLWNKtEWBIlBpmkQKSv3PIEqyBnPMfdIVOTtoWWW2F1CDmYcvbWO
 0TyA==
X-Gm-Message-State: APuU4Z+q1AtQ5Ny5dyks9Sf6rGRxnVlJ9iRUIDLb1jCtZkk7pZZPPh3N
 Hhj/AzCU+8CPKNvHYHyXDsSMz5QilLEnmRiUBLLiMAG9Ch0l7cCHE79swYPICUJFGXo=
X-Gm-Gg: AZFdTZeP1hMk9zkRCq/LnrcxIoKPNP1hX6XOIAlWyYvFpgbCh5kEZQZYhUdUg+jKMOj
 srtByL1DK6R05tbYspHpvbYVhtr8JmNWiqjFCnshI+fGo7BtIFcm43aFkMPYEvNpw4ih/yr7sOA
 8rmznluRw3hEStNPng3ibOxbIF9SBEqZNXu3hTU4XWWZecBHE0pVajZM6ifbb9SqJlqcDZdu1Fh
 sEoDoSe/VN1dhacjOp/8OUOdUs+qT4jUtgeymP/yrWzgPgr1duyDgVT44TVDNHT6ghzP7LXHDh1
 i14bWjclyBsHCfsrmCVLsuCkFI0PXRE9hOZTpR3Q9h52AXX64oEBReyOehDumoaZqbq8qkYs5fm
 tf+ANbOUA/1nB/a/Ep2aAfqcDjAQbGzsjE53vpdONx/tloxZIigKh7BqYtki/ZeGScGOA5AZMPM
 qMhUgLS4xg2UCm85y3Y5pgpDASM0C4JjhBPnIUVo/iXzt6jfNLHaVMzVQNliUzCcYPYZSvnKX1k
 0Bgf/WnSvvfrhKYckU4WgJwkT6v8FEMUJJk0jBC1fTnSy3qC2oLe+pRE0YsXU/+AYR0jCfz8Pr+
 FboC8fzqiG2EYaoLaTmd/oQwQ5gAvkA80w==
X-Received: by 2002:a05:6830:4117:b0:823:d058:c236 with SMTP id
 46e09a7af769-863ebef11d3mr2857638a34.3.1796340415804; 
 Thu, 03 Dec 2026 15:26:55 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm483765a34.2.2026.12.03.15.26.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:26:54 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:26:03 -0600
Subject: [PATCH v2 2/7] configs: mediatek: drop MTK_MEM_MAP_DDR_SIZE from
 Genio configs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-one-defconfig-per-soc-v2-2-b172a2eab274@baylibre.com>
References: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
In-Reply-To: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
To: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 Julien Masson <jmasson@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1342; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=aeobuHpSGjND5bOP5REv1WApftiBiVN+t70//X0HUUc=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEfqdP6KNmx1wOqHRbOBS202Y61IMizKCmQADo
 3vZ5aPxVe2JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxH6nRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AUigH/jY/YRQQ9c3mTaUeIyWmnsBOJDpLsumhApWddZJ
 M1l56vQy/AG4AZoh8S11nH4G+0i0JIxHCwh7E5JFgYTc8nxCVytduEXc/+/LdIxzGwhCsmr3RSD
 xgoodlejUuXuC/KB629eDadjAYjCPyCJS4zowhBONNJBBREC4vyIak+fuV7VvA7hMW53WRXvrOt
 mv25GJbaqvWXA4F7+YzJwoFmHsrE+tnfMWsa2qUIxylRlcrYVauys0cDYuka0UqOo8YSE1eKI/d
 GE0CttDPWH28O+eh9zEFzS5pWbPFZpbfk7VO4uQ7cIPS5SQYTUeHrPeVLeXTIIGwc+Hj7NT7Gx1
 ofJU=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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

Remove CONFIG_MTK_MEM_MAP_DDR_SIZE from the MT8189 config fragment and
the Genio 510 EVK defconfig.

U-Boot proper now maps DRAM from the DRAM banks in the devicetree, so
the option only sizes the map used before the DRAM banks are known. The
SoC default, the smallest amount of DRAM on boards with the SoC, is the
right value for that on every board.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 configs/mt8189.config                  | 1 -
 configs/mt8370_genio_510_evk_defconfig | 1 -
 2 files changed, 2 deletions(-)

diff --git a/configs/mt8189.config b/configs/mt8189.config
index 2285bc499d5..63fdbad8baa 100644
--- a/configs/mt8189.config
+++ b/configs/mt8189.config
@@ -7,7 +7,6 @@ CONFIG_NR_DRAM_BANKS=1
 CONFIG_DM_GPIO=y
 CONFIG_OF_LIBFDT_OVERLAY=y
 CONFIG_TARGET_MT8189=y
-CONFIG_MTK_MEM_MAP_DDR_SIZE=0x200000000
 CONFIG_MTK_DRAM_DESC_HANDOFF=y
 CONFIG_SYS_LOAD_ADDR=0x4c000000
 CONFIG_FIT=y
diff --git a/configs/mt8370_genio_510_evk_defconfig b/configs/mt8370_genio_510_evk_defconfig
index 2ddd8d2a36a..b45ed21c646 100644
--- a/configs/mt8370_genio_510_evk_defconfig
+++ b/configs/mt8370_genio_510_evk_defconfig
@@ -1,4 +1,3 @@
 #include <configs/mt8188.config>
 
 CONFIG_DEFAULT_DEVICE_TREE="mediatek/mt8370-genio-510-evk"
-CONFIG_MTK_MEM_MAP_DDR_SIZE=0x100000000

-- 
2.53.0

