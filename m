Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9553A606A337
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 22:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EWO/Cem0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9DZDHnX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F75580CD4;
	Mon, 14 Dec 2026 22:23:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xfpkMjXQjkZP; Mon, 14 Dec 2026 22:23:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5FE6480CCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797287032;
	b=VnAQPn9CHG38HFtp6P6rP0wsp+QGOZ5BqTHfGWl6py13xYSrBtDI6Lcv7MBgre+eJvG2
	 A2TWzdmIDJagiAXYQBnmBAprtmSwb9LwCDtF26KMc/QzHJ5cD6Q5y5Awjb5K9x6Q2OyFQ
	 nROX+ZBvLKufqZocH5upWaqqYCRijKy28i7VmO7CEOujnd+zMMNmw+QB/1qiEVVyJFPGk
	 HfpvqRD2lWGAajRIxIbxoJIvQa+4WxJOjBjqIKbm7ZfQ488UpsB1OnhS4X3e4iRrILfog
	 THwuJCWPmQkzwmP57TInIjYVYWsR0qYZy+wG8l4k6cHwAXuQaD02kRAlMf3VSYdc4jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797287032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vkJk7N8vV6ohOYNDBejWQUzNkOhhQkLAYQwDGmNSz+E=;
	b=s3bHfMW5kvpNLAgZJUYvMlhH9plGbkirdIvLH9l+lKI/dwMIVL/7LUqW4kQFnNPW57hx
	 AlV6D+/8go0XrsTaCSazXn/A/zQsuq3Ky65g5soJckH4wz36nfwv1U10xJeXYeOrqt1Ua
	 CttGoV5hALLbESX9h8dhSm/J994q/4zmmTZqVVRfj2KMXx1ZHfD9d2hrAYO22H4FU/XF3
	 XgzxlBLn3GIOq+wsWFVRoh4MyO0VP6GAeyHtLB1VTx0ZvPw394sGV6epJQy7smO/H/NaW
	 8hY/9ruWnTPziqRWhQeER0hZutsmwiEhPxqUDQJBxLdzE8OGbdn/yNgtYyg29tPVynw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9DZDHnX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797287032;
	bh=vkJk7N8vV6ohOYNDBejWQUzNkOhhQkLAYQwDGmNSz+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EWO/Cem0XEaJiqI1NloYzgtJkv2TMjTdoghOczGIRfDLnquVHBJJkh26v6rsJs8yn
	 BqnZ7jsMEduXGKVjJxtgFvzKcC7PFTvBswrN9bQjhjNt6emi5m90nvcMH7UEYQ4W1H
	 oPqrpDNA/Kw2PCSxfTHjtgDj1gbOgtkkKtVUjdEq7KOmuVO2qEBG03OdvJ+QRPM/7k
	 S/i41BkmGHVBSjORTwebFadviVbmf35NcMzM0m16O8AHloPmEKWwIae+2YXN+NopYX
	 DAfMxP5MhmlY0cL8IG5bE1WaWq0AOE2J1J0Qrfbh1vpUf2i7R0cWjaXZSdLBsjTBnn
	 BmXr03jb2nGEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FE6480CCA;
	Mon, 14 Dec 2026 22:23:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D65E111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8AF6880D34
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L9n4XNEljrsY for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:34:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A25AE80D2D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=t9DZDHnX
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A25AE80D2D
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:32 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so17217675e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797273270; x=1797878070;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vkJk7N8vV6ohOYNDBejWQUzNkOhhQkLAYQwDGmNSz+E=;
 b=t9DZDHnX7mX97U6uPlHUfZYQseUICRE/fD7J5pP3uWsGfQMMvzTjMOUIh/J6fstrsM
 zq5E2hdhIKuU5q1TS9gD04KuckoR6bwKj0ewBAHfuQ+9/Cgk4GTRa6U3NkAj+Rley3Wg
 1GJvSgcv14Wc/kdJJ1fjve5Mwv2r9/kfapbOZEosyCop1Jg7JmIJOLvsPYhX+v06LpJV
 FpIoL94xxtKfr3x858sCZoKFZUao5gY/q0AvEIFUqubNgZ368p1p3l0shA2cHl55vlE7
 gPs5BRlfLYKwc/Vy+DTNWnAO6N1a7/Yh6la5+BSU/1DNx80hsluq9nDCFXiWLYyPNZh5
 TFwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273270; x=1797878070;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vkJk7N8vV6ohOYNDBejWQUzNkOhhQkLAYQwDGmNSz+E=;
 b=VWlZVE1eRNlKWM1e4TIk1MWVWV2CjrDAgKSIOZ1Lk5I02ts6MeG+Qre+4Q00m3o6+/
 FCak+GOArAkKnCcF44gVDPVxWBiv7pJLsC25igltSDVyUng8V3tTe0Q5YxUzivBxAxV5
 XFRKeOHe8nY7V3YhKDWAaGw2LKAEMzIyTd/ZPhBFgf9wRgtVGCpT9++5wB4ayveSbuCB
 te1PDo99tDwetmIvckVMc45DTcfcP2pruhrsotw5rsO7LXzY8ruik2Ttk8DJR7gs0CUW
 J7AUzJZq48ZCco2cALI7N0afcvOr1uG3d2hg1nb2QiKCbhFY6/Tkv6I3S/CXZl6atJUy
 FLFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEG8ubhp1/2G3JxxfL6mScQlBkqUj45v8vFj3Pcy/ljd2xp/UuvM6yCfaRd0pk4rPM/BDV2A/c=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/EN3zvTFSq5JnN0njw/2jVI7Oujsh0OFpSNJGTLdkpuQmniNge
 lPMw2NVN1DgiPjlrFSVGUtycb3jJbhF55ptEm6PuLBisGdFkX6apMaWw
X-Gm-Gg: AZFdTZdRpYC3LgdUXIvki5hR7VMgPVpkySMQTqmOpYFWqbp9XmuMXZsF2uDj0it3q7V
 gaBSaFTiwwXfAAssPzcsQDndTvkhp2KCi2GpjyBNFOiOHbJVBFaFM0sf5iWq/CCjmdouM7ZSG5P
 nhvIUaoX9397PM+nh/zmY9Y1juks2HRyPluPYzzBZOL3MoTJD0TgVVEQO/Iwh/7oRGRfk/jJKd7
 A4FpVzJEVhaLJo+mnRLOCE38gFTwoz/EEkhDto+w/o/aRg2t6Jcq3D7rz/lT+LfNfjGnEpIfSvm
 nGmfd52MJFiE2SLvioZIYwws1F/m4h1O3RjIYO7kFXHDAFugTwaNdkOrL1rlU470gD8mlwwpOBU
 ljXKlBaV8Pge5fCDIBLM9X5ETno78xkF2rXr0R4rGzWiP/Ws1PV6uEE5q5YXb9khH39deFVQzTL
 iZqQjDB+X3WWgYo0VUIS2kRSuU3Q5mRciUJJR9Bi8/tyI2EBG0wsL2eVSaPY7P30TM8ikpgXVoP
 ZjWapMfK4JCC1yFnHYXciBmf+mKGK4iJYYANDVJAQldGrgDHeJ/VmQqX3X611O4+NkXSCO3mdXf
 jUHhPRL6W6U3WoEcaJoQYWBaxeoYCt1rLwrC9k/4OzAwAky5E/SQKu9x5oPh6s2s47sf86dsWFQ
 3cQmeeKmrELfxMNurJGaZss/XR9J4ZvBmIg==
X-Received: by 2002:a05:600c:8717:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bc368a2601mr118329485e9.17.1797273270259; 
 Mon, 14 Dec 2026 10:34:30 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it.
 [93.34.92.103]) by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bc27bf1a3asm216081365e9.1.2026.12.14.10.34.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:34:29 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Peng Fan <peng.fan@nxp.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>,
 "Lucien.Jheng" <lucienzx159@gmail.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Ye Li <ye.li@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Pranav Sanwal <pranav.sanwal@amd.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Raymond Mao <raymondmaoca@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>, Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Patrice Chotard <patrice.chotard@foss.st.com>, Yao Zi <me@ziyao.cc>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Charles Perry <charles.perry@microchip.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>
Subject: [PATCH v13 01/10] misc: fs_loader: fix ubifs not unmounted on
 dev_get_priv error
Date: Mon, 14 Dec 2026 19:34:02 +0100
Message-ID: <20261214183418.1308958-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214183418.1308958-1-ansuelsmth@gmail.com>
References: <20261214183418.1308958-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 22:23:49 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When dev_get_priv errors out, the ubifs is not umounted (if used).

Correctly handle this handle condition and while at it also return -EINVAL
instead of -ENOMEM as a better error since no memory is allocated but is
actually an invalid scenario for fw_get_filesystem_firmware().

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Simon Glass <sjg@chromium.org>
Reviewed-by: Neha Malcom Francis <n-francis@ti.com>
---
 drivers/misc/fs_loader.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/misc/fs_loader.c b/drivers/misc/fs_loader.c
index 293db94dd296..f6c3ca573098 100644
--- a/drivers/misc/fs_loader.c
+++ b/drivers/misc/fs_loader.c
@@ -196,8 +196,10 @@ static int fw_get_filesystem_firmware(struct udevice *dev)
 
 	struct firmware *firmwarep = dev_get_priv(dev);
 
-	if (!firmwarep)
-		return -ENOMEM;
+	if (!firmwarep) {
+		ret = -EINVAL;
+		goto out;
+	}
 
 	if (plat->data_type == DATA_FS)
 		ret = fs_read(firmwarep->name,
-- 
2.55.0

