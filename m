Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27E4606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WIUIbkkm;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iR6u/4Dt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACE538667B;
	Thu,  3 Dec 2026 23:27:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P92EG5KYGMTz; Thu,  3 Dec 2026 23:27:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A63E486658
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796340424;
	b=hidfAcgCyACo9vPaLLvcK36VdB/Ut7bUfbZTBT5IHsFU2sumfXzxclxDAbtK4wLSd05X
	 ksrUVrgEj5Xd1hKVvijg/MGVFvFo4HlBq1XAPC6tCvMwdkqjlC70oo+dBx1Iz8cTfyNeb
	 bcVkDvICiwIFrDrnEFpsuhSk+T93uwT6t/y1jMrq38Cv2gMnV/YFuFaLAvcYdVOmPE615
	 p7gHpoVcdxQYu3YEOmDMZy6zdJcfT5Vag/U9z1yf0o50mvhDfG7hzgvsFpgqcm7hDxC1k
	 N6uCkvzre0o0gTIlorWkHotn2QWgE6Puf/4p8d9PY+RFDkWA6I0GQMKfnhMA6BRNJow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796340424;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bXoRNy5nhYR7YOfLfdeTUeKT6k+qxZVw9q5Y0iVWAvk=;
	b=pR4cU94V+u8ily01/oZCrZpYAKsHw1+K9FxHHsyJywAuIPSXT1KiTQZoaxStoRQI6QbY
	 2XXWhaSDDwFGgfiNZVCevYCZxuvJCwzdWlalIHceC9E9hg9EB8C2xupo6xuOVXX+g8Yoy
	 PMnfTElMeW6wIDTAqJjru12NHvlmg1BpGvjITrmNYPP0H3PZcv6NaiGJysNhHNGYn4F6n
	 FTmWZ+4/PgrR5loIWDU5fLbochHRsU0pOJY8Um+uC4z6hyUWitMY1uZ+DAqZvsHL/mOgd
	 6EgazQX2gvNqpMnLGHmKtZvnGJBgYOhGIWv4vtlVrSTzzQPPak56gbFD390+vAllKBA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="iR6u/4Dt";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796340424;
	bh=bXoRNy5nhYR7YOfLfdeTUeKT6k+qxZVw9q5Y0iVWAvk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WIUIbkkmJg/MeowwRf8lABayK2Lfi/o1+i/627WgcXTLdM6XOo1ebnbEgsV4BofFM
	 FKV390vyepJrEodID3br7E198rgTruf+KjDr57SkvZLkKdk4HjiNmgm9Q3ry5I0ae8
	 pN3NkErkVlaYpdnCs2I4IsZYBppBeJORXFzaX8BVP+wao01XPJ5HH458GfqdhGVckT
	 d+dcgH290e0CSceZP7JkhViFDC23NW//aVFaauTGfaWlke1u5f2la+EuVH+/g+gyYo
	 OM4Z7cJ4kl54gKXStkvwduSBkAzhPkVgeVJINIyI8fL5bB3NCqexdmEx+i7ng9mu56
	 q/NPz1bZQFAcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A63E486658;
	Thu,  3 Dec 2026 23:27:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EF44932
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5DCB386609
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r5axN8OEVi99 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:27:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3133B8657B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=iR6u/4Dt
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3133B8657B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:26:59 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-8629fc8ad64so234228a34.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796340419; x=1796945219;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bXoRNy5nhYR7YOfLfdeTUeKT6k+qxZVw9q5Y0iVWAvk=;
 b=iR6u/4DtfYO4D96XFC6JNw8xoKvuCNmn/VkIgYALwox6K9TFT0OCQKiwYZgy0R9YZz
 ZP5iwAC9uK1r0y6zJxosHlghWaRwzPO9FMd3hpjscQlLP12oUUDj5RPEUWp9wNBwSUzW
 t9UcAt6OtwO9ZSWIvYLar1Gm6w4ZuQzrMP2jITYC9aAqWZj1k8Uq8mxa1ZZfw9aNYGCT
 ZQbOJv3tjn6S1EAFyK2JzY/GMPZYaX5wMROWvUrc1IEydFOJ30IAGalX8i4egnOAwC4g
 uJ6hdhGIuyhOrWWvrtiqccgRM29+P1qEA/byCAakZ5VjRTFir8nBwr33GbyT3P1TL9dI
 x/PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340419; x=1796945219;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bXoRNy5nhYR7YOfLfdeTUeKT6k+qxZVw9q5Y0iVWAvk=;
 b=bF4dhe4HMliyxvacLVtYv+MgUX1fhl2M0e3pWF5WasXV95A54Rr3s1gOsMYrFye2JF
 WIreQm6oIKB+QWD3kCIexQV7EBEZPmH+kQCGn3g2FYkWaH/wXZfqwxjJRRpw+aFTYdEh
 9/VieLTtUN5MSzGn/K2M2tNagKqQs9+3YXaYRRcB77KXPULSbB9APaNVPN60Y6OR8sbX
 IKOtays3m3+aEnmvJCI3AJpQKkHKU6luVPKy+q5q/8UaFasij9sPhG8CvTazT7+DoCXS
 Rwd4nWJVmDF4SoykZ5htk0aHp+PxX7+8fBC0RSgm5ETgBEV28WGEvXYft/8+4XbWSPNp
 KGNg==
X-Gm-Message-State: APuU4Z/GxJUorfp/OgllBGjotKKySSdihXVd+JiUH3EXwv9j4uJqst4Y
 LHQt0xlsGKRJQSrLync6WZ8uS+oLozMnXJpe7T57ov4AK3kvKzo/ouNXMSWdJmLB3XQ=
X-Gm-Gg: AZFdTZcADIK0DD5fE5v/yQ0UQKVij/hv20FW5KgqLCTlSdCuuG6YtGRjsgLE7PVEO6Q
 xuQE6LKetmA2OmMmA6/QUpH8O8ounOZ1RkVq6CecILN1hZOho7rZgukBYLfcTPe1CenbnVMiuVK
 J+I9DlGoEv9xSUj1xcKiM3dcTTs6RQ+6NFer8rEofd85Sau0EtZPxwOyW/wEaGtK4z1u0xrWEr/
 BM9RmV0fqUaoirggYhRdbfMZ0Htm7lE0ATHF7Y29pUCzjpdhhe4ouLUpNDporctBY7StZJxmhAK
 7EMKwhMVEalyphOxiHri/s+JTYT5DLJr4ZdgyuvLhorTFutA/adugMplrNwJU5eWMjJnJbA4nl6
 0G2rOT/SyzNnWb926JKMDY1aZ+W+PmlBoqN3rnDDZMMPJ1PxLszCYM6Nlrl4bS1JGc8Engfz6Ta
 B6sCWs7H2P1OXk6qoBySLzj4nsy1i48u+IXh43TQ/xFGLKlshPuOZ6ipdKGOQzWNKGeNbaBw2Ll
 TT65y0p8XIsEBt+hEGHliBQn2FT0iHof3zpvTQTrsrSO4S9JUg5QI/LiGABgvQYglsinKxGxbzK
 R8RKMdTL03CTjjj4kKznMxhdiAb+MOO8aA==
X-Received: by 2002:a05:6830:4428:b0:862:c4ae:7ff4 with SMTP id
 46e09a7af769-863f895cfd7mr418254a34.3.1796340418836; 
 Thu, 03 Dec 2026 15:26:58 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm483765a34.2.2026.12.03.15.26.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:26:57 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:26:04 -0600
Subject: [PATCH v2 3/7] configs: mediatek: drop DEFAULT_FDT_FILE from Genio
 defconfigs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-one-defconfig-per-soc-v2-3-b172a2eab274@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2447; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=5EApQfRk+pD6miwxWgOHRt/79rlJSZLSg7sXctC3vZI=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEfqhBekO3rzUanj6TKNyQpYYoBP8Oct91Mcxh
 OwLd9CFk2uJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxH6oRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/ARQIIAIMBlFeG7uoQzEC8nbtUmxs2263FOl3qMO1kkH+
 h963Mw9bgSVja1q69Nm0Bnrd27X+F6ZKUJde/oXOk53bPLwVGhpY4IcfDZDcvTZ1jItoqJtvtXR
 Wl0+Zg08eUeY093VPXVVivIr3cZSIHem2XXKemTNZhpDtR+RikDBpLLL55oKRu7GpPj53dJAh9K
 i7uu3OkTTUDZWht99UtDDQUeVDc3SSOh8Egh+mkSvPV09u6zTZhnJa3gDzrIiShE5Ak98wsv4Ee
 vsBvEe0LqouLu8OCJqs7v2/jmPmJYtgrCW4EJxVre/YLGgwNP098x3kPJxEjhxgErHIrzeaQMAk
 6F9g=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove CONFIG_DEFAULT_FDT_FILE from the MT8365 EVK and the Genio 360,
520 and 720 EVK defconfigs.

Nothing on these boards reads it. They have no environment that sets
fdtfile from it, so it has no effect. Which devicetree and overlays to
boot is up to the OS image, which U-Boot cannot know, and the option
names a single board, which gets in the way of sharing a defconfig
between boards. The Genio 510, 700 and 1200 EVK defconfigs never set
it, so dropping it also makes the Genio defconfigs consistent.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 configs/mt8365_evk_defconfig           | 1 -
 configs/mt8366_genio_360_evk_defconfig | 1 -
 configs/mt8371_genio_520_evk_defconfig | 1 -
 configs/mt8391_genio_720_evk_defconfig | 1 -
 4 files changed, 4 deletions(-)

diff --git a/configs/mt8365_evk_defconfig b/configs/mt8365_evk_defconfig
index a608cdd75a1..88c6fe55667 100644
--- a/configs/mt8365_evk_defconfig
+++ b/configs/mt8365_evk_defconfig
@@ -12,7 +12,6 @@ CONFIG_TARGET_MT8365=y
 CONFIG_SYS_LOAD_ADDR=0x4c000000
 CONFIG_FIT=y
 CONFIG_BOOTSTD_FULL=y
-CONFIG_DEFAULT_FDT_FILE="mt8365-evk"
 # CONFIG_BOARD_INIT is not set
 CONFIG_CMD_CLK=y
 CONFIG_CMD_GPT=y
diff --git a/configs/mt8366_genio_360_evk_defconfig b/configs/mt8366_genio_360_evk_defconfig
index 325adcc8847..c620a0b3ecf 100644
--- a/configs/mt8366_genio_360_evk_defconfig
+++ b/configs/mt8366_genio_360_evk_defconfig
@@ -11,7 +11,6 @@ CONFIG_TARGET_MT8366=y
 CONFIG_SYS_LOAD_ADDR=0x4c000000
 CONFIG_FIT=y
 CONFIG_BOOTSTD_FULL=y
-CONFIG_DEFAULT_FDT_FILE="mt8366-genio-360-evk"
 # CONFIG_BOARD_INIT is not set
 CONFIG_CMD_CLK=y
 CONFIG_CMD_DM=y
diff --git a/configs/mt8371_genio_520_evk_defconfig b/configs/mt8371_genio_520_evk_defconfig
index 9a5e68e48ee..612cbf3783a 100644
--- a/configs/mt8371_genio_520_evk_defconfig
+++ b/configs/mt8371_genio_520_evk_defconfig
@@ -1,4 +1,3 @@
 #include <configs/mt8189.config>
 
 CONFIG_DEFAULT_DEVICE_TREE="mt8371-genio-520-evk"
-CONFIG_DEFAULT_FDT_FILE="mt8371-genio-520-evk"
diff --git a/configs/mt8391_genio_720_evk_defconfig b/configs/mt8391_genio_720_evk_defconfig
index 3fcd08be50a..d1ca4f3731a 100644
--- a/configs/mt8391_genio_720_evk_defconfig
+++ b/configs/mt8391_genio_720_evk_defconfig
@@ -1,4 +1,3 @@
 #include <configs/mt8189.config>
 
 CONFIG_DEFAULT_DEVICE_TREE="mt8391-genio-720-evk"
-CONFIG_DEFAULT_FDT_FILE="mt8391-genio-720-evk"

-- 
2.53.0

