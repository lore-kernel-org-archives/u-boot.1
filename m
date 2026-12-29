Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016FB606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gbWfU1uF;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ysYSa217
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1AFB40626;
	Tue, 29 Dec 2026 22:39:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CBqcUMIi_v6V; Tue, 29 Dec 2026 22:39:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E7F76405EF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583990;
	b=B8kioMr7ebk3MAOhc1obMhsl3Ez4Arl79mktLVqemqbMU+THYN5CqG8MmgxNGFhBjCQy
	 xuTI41nbtzSO2QjQ+ZZnkC+Sum1uNL3H9ShZV5NAmytuCnV+1iffe6CrRx6lVc8pumN0W
	 WNO6zkNTP/Gie+1NtXDl84W5FNokrre1j+oqhoxgoq54kSTEeYJNPOH2ct+aSuhCRf+ef
	 TjpjlvK5brgfC8qiLGMFQEI4uJLLyrycVnN7w/DMGiXqOKYQtjBwNBUULAmCr9XNbjrZa
	 Lj6wZ4OcYXsMD5R02wtS2XO9F/tn/rkJ625AiLiSmbMsztIy5icout+aU7pLf3uFRbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583990;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=by4Lh1qXjCUbztKNHIL7YjRrAi9dv4hIH/CY0lkJiuo=;
	b=YUWGShpzrk2FUBPEZSEKMKrTQi3U1nQuXCs3TPYlhn3+uF77H6ND61L+YMEW99m+CwW4
	 c7WSF1kUFYxVDwyLxi7zW4LX930zkQ+eZPwC7zZU/P8CsmUa5PwFQdc7/3IZPrZjZjTLj
	 nTPamSvnyIF+MRgbn1YIfaXS6hzVup0b1PloezdmtxCQ6C0OPAtspXvHsixQJjup2lMlN
	 WInRmX+kABr04PdqOhK+csM/AKZsop7wVTGo/lNeb8AWwyhjfRO/UcGyoaM0jk8DtiPUx
	 f6lwGCzI45x4p/CbnhAVSktoPHnX6dR7j736wDc6EwlYtGCwU29cMWb3knLSPX/BRDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ysYSa217;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798583990;
	bh=by4Lh1qXjCUbztKNHIL7YjRrAi9dv4hIH/CY0lkJiuo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gbWfU1uFPNxFb47sF6zpen7KbbmcFTS4H2adHSGc1bDN3fFc+Mg6Zb1e4lO+KvfZH
	 LgEedrKGu/Y3z81JdSHz3lu+Ni18hrM+TAJlHFK8Ojbqfph4wQYj8+UfOtuNS58Jgb
	 ruaV3p/ATPHkVjEXqIMFhyPJIWKS1Sbs11pPsn6xpydjlkJQjNlXLNKEENFowEtzLz
	 REbu6H2sj1zibZO3dx564kjVCuvMT4ninj2Fj1wiqWVPCML1P9OsMUJnhKDpNTeo/P
	 OSzVrfB1bNca9cfJxVcfkHCINOO5vwuTXYD83b8yDRRJYXXt2b1MoE+qZtE9UiJrxu
	 F7FIuuQ09fXog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7F76405EF;
	Tue, 29 Dec 2026 22:39:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8725191C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 763E6405F7
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KRuRYHaBnrDS for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:39:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2C292405DE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=ysYSa217
Received: from mail-pl1-x62f.google.com (mail-pl1-x62f.google.com
 [IPv6:2607:f8b0:4864:20::62f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2C292405DE
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:44 +0000 (UTC)
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f715bcb8fcso39806625ad.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798583984; x=1799188784;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=by4Lh1qXjCUbztKNHIL7YjRrAi9dv4hIH/CY0lkJiuo=;
 b=ysYSa217tAbWaQybOIWjZJedq6ca6qUA8SLrqxrdNQ275/lAIRPx/GwTZ5aVBguViV
 8LdqfXOTKW3x0FPzP1CEur1Dlul57JgKfGBEHFMWyjhBp1xRRSP4zIKkzFL1EjL/KBEO
 76Bgga6nh47wlUGpzykbXO6wqp0rzALLOtNuXmzpDhXndkh+ElBE9NQ3ftCw+a1at8vc
 R4IHKsq6DJ8LLEcO1P9GFvfk0oycWctMPIjBP5ym6yFJ7BECBNjnhhn16bgJGKTNTfcW
 upQ+lIuqtMjf3Rf/VipS0OnA46HfqTPvLI8eyfLuirOK0i7mnYrA7UncwE8yyi1lZl92
 /30Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583984; x=1799188784;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=by4Lh1qXjCUbztKNHIL7YjRrAi9dv4hIH/CY0lkJiuo=;
 b=LTFlrkSi/5KJlpDIfLbYGTMNHF8o8fzSwrMKCeVxm2t1pnnt5oRpvR5VmgVLkbXtN8
 5Y3euwjUUrEBW3ogyu1K13OeRjLdU/ORdUNRymu7oeHfYbNrRd5+AQAxR/3tVEFaSzqu
 6E4wV4urT9/z5BHY8H3+NiYYJdlXEQpL4SIe6SKjYR3huaHlmt6MLeJ0uBGD98PePsNu
 aV0Vkwf/b7aWmJRd4ilaWHf6UnUXn2FhlKuREqkPeBgHsQ06rDP/tCtN74viUad0BSkt
 NkC1qeVyyYFcp59kF6Xf6oHNMTC7AZcurd/WPHbnjuCpVwTeANMw20npYK0Bd8+LEKP5
 zp3w==
X-Gm-Message-State: AB4q+uFM0epPNA4ZhoPEnmmADmfPQeDqq0V0D5/Z57YF/wSbkO5BPkDm
 LeihL+Ih4oJcqCHAqIzyqHcat6dkKSr0g17z0j9N97DewHhLPUoUDTiIrAbuiE0Dr1s=
X-Gm-Gg: AZFdTZehpF7m622ljE9thd6knz+jKIe7QE8GTQyL0mKw4q6v5puqqbdAEqUswC5E/Ob
 EwqtQIy3l/+3waFpJs8CHdeuLc4j539VyqiwKy3b6mw80zZkg5XK4Ny5nlBVCxVGqBecbktO+vh
 RIQrfD2MXM98kHXBtgNt5/TDosvB7ZPsixBRaKN3QtrhKf0FlLVOo2W+v0o83Lpqqhr/djK5vHc
 x9NJiT3MfjXa0+rG6ph/Hfl7e1lDOB1ahoJnc0XEHNcx3KnIsY1yvPJxD/YpAkdaTCUy5TwfVkq
 HZQTnksfTZn5hfnN7Hk/LuSV7bjjfjrJHGzogvSvlcvtajbIFZVYkBJkrKqXYOU7M9FnrYXGAjz
 F2DJ1vBgOaOPqcfxL3RMdjq4tJF771lWXq1lyar5YU7KnUnEVYnvkWIl8JFK8VpmWPSExSEZH1z
 +/brPcAXmxncZMsGUAXnWu2ZLERg3boddHFDrndk6U/+hcGvwKFJDtHc2qH8BX1fjvmO2Exw5RJ
 oJ9dE5tuey/3iknZsLaoilXvVsThyMkMzywlgdJUdrY6vDVqwP2b7/JybUul6hQNHcIhNbRt0kS
 wjBcVARJhVZ2pDKxRSQnhGcfdRclP+E0L82Cho63vGRaZQeEcJ3Yq7zN7zgTBVocd97yxrYPGSU
 g1Y4Fu5BGypWHmxb3MRKlJoe0juOKWpI=
X-Received: by 2002:a17:90b:4ecd:b0:3bb:a3ae:9d1f with SMTP id
 98e67ed59e1d1-3bbbb451699mr19751075a91.12.1798583984098; 
 Tue, 29 Dec 2026 14:39:44 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:635a:5287:b279:38c8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm26725569a91.2.2026.12.29.14.39.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:43 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Tue, 29 Dec 2026 14:39:35 -0800
Subject: [PATCH RFC next 05/10] bootstd: keep method_flags across devices
 in a uclass
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bootstd-dhcp6-v1-5-14ff35b30222@wkennington.com>
References: <20261229-bootstd-dhcp6-v1-0-14ff35b30222@wkennington.com>
In-Reply-To: <20261229-bootstd-dhcp6-v1-0-14ff35b30222@wkennington.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Igor Velkov <iav@iav.lv>, 
 "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>, 
 Yuxiao Zhang <yuxiaozhang@google.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, Peng Fan <peng.fan@nxp.com>, 
 Vincent Jardin <vjardin@free.fr>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Denis Mukhin <dmukhin@ford.com>, Alexander Koch <akoch@initse.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When iterating through all bootdevs in a single uclass (either via a
direct label with BOOTFLOWIF_SINGLE_UCLASS or a label list with
BOOTFLOW_METHF_SINGLE_UCLASS), iter_incr() passed method_flags = 0 to
prepare_bootdev() for the second and subsequent devices.

That dropped per-label flags such as BOOTFLOW_METHF_PXE_ONLY,
BOOTFLOW_METHF_DHCP_ONLY, and BOOTFLOW_METHF_SINGLE_UCLASS itself after
the first device. For a multi-port label list (e.g. boot_targets="pxe"
or "dhcp"), dropping BOOTFLOW_METHF_SINGLE_UCLASS caused iteration to
stop after the second Ethernet device, and dropping the method filter
allowed non-matching bootmeths to run on the second device.

Preserve iter->method_flags when advancing to another device in the
same uclass, and add bootdev_test_uclass_flags in test/boot/bootdev.c.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 boot/bootflow.c     |  4 +++-
 test/boot/bootdev.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+), 1 deletion(-)

diff --git a/boot/bootflow.c b/boot/bootflow.c
index 38747d35c29..c5c5d736f9a 100644
--- a/boot/bootflow.c
+++ b/boot/bootflow.c
@@ -415,6 +415,8 @@ static int iter_incr(struct bootflow_iter *iter)
 				log_debug("finished uclass %s\n",
 					  dev_get_uclass_name(dev));
 				ret = -ENODEV;
+			} else {
+				method_flags = iter->method_flags;
 			}
 		} else if (IS_ENABLED(CONFIG_BOOTSTD_FULL) &&
 			   iter->flags & BOOTFLOWIF_SINGLE_MEDIA) {
@@ -450,7 +452,7 @@ static int iter_incr(struct bootflow_iter *iter)
 					log_debug("looking for next device %s: %s\n",
 						  iter->dev->name,
 						  dev ? dev->name : "<none>");
-					method_flags = BOOTFLOW_METHF_SINGLE_UCLASS;
+					method_flags = iter->method_flags;
 				} else {
 					dev = NULL;
 				}
diff --git a/test/boot/bootdev.c b/test/boot/bootdev.c
index a02834edf97..a323b403166 100644
--- a/test/boot/bootdev.c
+++ b/test/boot/bootdev.c
@@ -778,3 +778,45 @@ static int bootdev_test_next_prio(struct unit_test_state *uts)
 }
 BOOTSTD_TEST(bootdev_test_next_prio, UTF_DM | UTF_SCAN_FDT | UTF_SF_BOOTDEV |
 	     UTF_CONSOLE);
+
+/* Check that method_flags survive advancing across devices in one uclass */
+static int bootdev_test_uclass_flags(struct unit_test_state *uts)
+{
+	struct bootflow_iter iter;
+	struct bootflow bflow;
+	int seen_label = 0, seen_targets = 0;
+	int ret;
+
+	test_set_eth_enable(false);
+
+	/* Direct uclass label (BOOTFLOWIF_SINGLE_UCLASS) */
+	for (ret = bootflow_scan_first(NULL, "pxe", &iter,
+				       BOOTFLOWIF_ALL | BOOTFLOWIF_SKIP_GLOBAL,
+				       &bflow);
+	     ret != -ENODEV; ret = bootflow_scan_next(&iter, &bflow)) {
+		ut_assert(iter.method_flags & BOOTFLOW_METHF_PXE_ONLY);
+		seen_label++;
+		bootflow_free(&bflow);
+	}
+	bootflow_iter_uninit(&iter);
+	ut_assert(seen_label > 1);
+
+	/* Label list via boot_targets (BOOTFLOW_METHF_SINGLE_UCLASS) */
+	ut_assertok(bootstd_test_drop_bootdev_order(uts));
+	ut_assertok(env_set("boot_targets", "pxe"));
+	for (ret = bootflow_scan_first(NULL, NULL, &iter,
+				       BOOTFLOWIF_ALL | BOOTFLOWIF_SKIP_GLOBAL,
+				       &bflow);
+	     ret != -ENODEV; ret = bootflow_scan_next(&iter, &bflow)) {
+		ut_assert(iter.method_flags & BOOTFLOW_METHF_PXE_ONLY);
+		seen_targets++;
+		bootflow_free(&bflow);
+	}
+	bootflow_iter_uninit(&iter);
+	ut_assertok(env_set("boot_targets", NULL));
+	ut_assert(seen_targets > 1);
+
+	return 0;
+}
+BOOTSTD_TEST(bootdev_test_uclass_flags, UTF_DM | UTF_SCAN_FDT |
+	     UTF_ETH_BOOTDEV);

-- 
2.98.0.rc2.307.g244b56dba8-goog

