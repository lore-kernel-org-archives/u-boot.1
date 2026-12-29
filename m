Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A883606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FFKLbs4d;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=GWoV2FLi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2949B60762;
	Tue, 29 Dec 2026 22:40:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nvgq3ARnoo1o; Tue, 29 Dec 2026 22:39:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 496FD60747
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583999;
	b=HrfxBSsyCarxheDeV+2aUbxoRnx6yKate0ObEMoR2PXlPGPm/y9rXWqB0m9IBwdBXtrh
	 3uLgzQCm4vbA12Q5idgDPnRTNfw0Nq3ma9WXYxTOv5cMSbIzPqsZG+YWp3XbVyVs4zq/+
	 TCZFEeFecIHMghFYRT09odXzEilvK1xFFB7OA0oHmfiL9E8JSeuZJTagduoUMpUHqhjer
	 7IXemVPF0bsEfeHbtY5dF4F5e3AVGTUvYnnETrdbP3j9RcO0EshZrjXNeYxzdxd2R+7Rv
	 fkaLINDEkY9JzNgDS/ThnAjb+s1CwosoeA9Ezm89njmhsAgY0g7ikRsLkneXEp0y3oQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583999;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=UN9LieCxPyJQiaxIyuqGDHLZ8JAnVx9o4aHhpo8pEiM=;
	b=LkrxQ+I52mYMjXMc9EeIadQL7B6pCa27KkDecdAhaAtlL+naE4vOuqRNz8OfJqaXkMgF
	 8MrnafMd72k++/txcBTX6rx5rHTKa0l5AegLCBJzyEc7oSlilGB3So9w4qWHBaZaL9hRP
	 8FCiveHsB7QbpNF2gsDHQq7MuMpJOQsL5dX1KVW2dnRxbvbXqYdfmra4mqBWhaih483l4
	 hNjuzyOhhmjsZg8hmpdq7uaYai9/xhFUaYN6OjN+pvzWjsf64m1ylVWCEutUiZDo0X9aE
	 uigZOP6nlVpZWF+nSzUiqNcg46v8kIvZbsrCRq1dB8w12gatJxNv2MxHbCgLwnRIjmQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798583999;
	bh=UN9LieCxPyJQiaxIyuqGDHLZ8JAnVx9o4aHhpo8pEiM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FFKLbs4dBootqBlKyGQTSDRQ5/ydsA7mnWas/9TLb8oyzoatBWX60+keLGgp3ywlr
	 /qjvaFrmQ97ixAGzERFPum3eufOQuFM3JAO9GzZWasLYsBHv1ZDQ6K3e+haStrBljG
	 C0M861AsEhCa9CS8ZcrqJSOItYf8N4vX5OE57tUrvQ2s/3AT6HSEuT5CoySgW8WoKE
	 nTh5R88+GGWMW0H0KkMUtxvjii9y4OJRh7ANVeJLg91rW7S6MO+D/qQP7ItMBTCQid
	 nw09qOXtjUe5PPp+oyorox78vPJRRzIWx9UzjAZVzE410kqOugKZWebN9/MCZeqWQ+
	 UpNS+nBZoFknQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 496FD60747;
	Tue, 29 Dec 2026 22:39:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B56089D5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9907C40603
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qIcaaBsIYkEm for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:39:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BFF15405B4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=GWoV2FLi
Received: from mail-pf1-x42c.google.com (mail-pf1-x42c.google.com
 [IPv6:2607:f8b0:4864:20::42c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BFF15405B4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:39:50 +0000 (UTC)
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8eeedbd7ae3so3017538b3a.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1798583990; x=1799188790;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UN9LieCxPyJQiaxIyuqGDHLZ8JAnVx9o4aHhpo8pEiM=;
 b=GWoV2FLiKM5z7JqO6UnK/NR4+wbpw1C5wHrvPHirzcUwrD8/iavNsIZiddy+aGhaZQ
 Jv+ZpQWNR7TAAgsWT8MY3wKLOTj3ArF6hdndJlMESfj4unlVkotsogA28gEiYCHUCbkI
 unRRwUO+Qr5+T9fs/E2k15AvkVBfwRtMMiyzoDfJb/NnPpr+Y6CSyx0uLyFuhjxLH/LY
 AVrjs/ozjiTnwgL7i/AZs3wM9o2Cg7X2EBDFAYysegGZ2hK8TyrqWcHhKKYFiBaIdPqv
 BFW3QPIi06u7PrJoChPaLXj6dAttZOutP4WJ2o8F9q7sBHqczgNESojaOXBzSnAkBIdD
 nGkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798583990; x=1799188790;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UN9LieCxPyJQiaxIyuqGDHLZ8JAnVx9o4aHhpo8pEiM=;
 b=tE4JaOEqmp34McI62zi/gZ3U+bWr7fBfStQQLVFD0eM/Y1nQgAMNSpuApzEz8L7FQI
 1mGCd9FF6l+5E5vUveYTTNF47OBkvBJKfLEmFrc8BsWsXKo27RGqOVkUxaIQ4fY4Ifd5
 kMqouZ5xTr1XpMoYTt3fy5NCBySvIKFXc482t34dCazbEj3aK4j1qdxhjwpSqNeEu9fD
 Q3CXZH/synWM7WHtToMbfM39v527Tn1gGrHqgJRRgJmk3uLsn2c2U3BWvcwwahw9UP08
 TPcg8nPNOZ6OtPDSPLkKhL5+oM1PznoOl7LyxPbFTxFuJXfm6W6DobseccdrxlbN1jEJ
 l+oQ==
X-Gm-Message-State: AB4q+uHN1ufvjyrq/UFGu/VWk376gj2jLGjVTbH+Z8zKo8ZNCIBj+s1p
 pxYyaHCaaCTy5PAhzk6JHLSrLHZUntHrH/0Id2VEB1ak8GmAy8bzk8aQ7iuGcP2zqgI=
X-Gm-Gg: AZFdTZe+8XbMq9ZrN5mToT3kaRrMr287QuDhzauCUitLuM5WysKvC+Lu0Han9BVUxbG
 6RZ+hfzUvK8nr5pKMPiRkyCtm5+8laCygmC9zwju4iQYgVZrOBYbxtD4GtYvTCVmo7+Fa1fBTON
 e4AfNRleT3njbzeaIYtH0HAXnMOYOaKPt4UcT3Twp9DRakMAqu4HXkfpFkus+Ct63vaRoWTCF+O
 UGXAaWEqSp9p0TAarqiiiNhOSQWYt36mr1iQnXLVQ2SzQ9jZLtqWgpn0WtYSg2F6la6xaOKBJKE
 rruC1J7thhM5UyozvpeGfMeNJ+reednsSHg/791BAVUvoX0WXzVlAoKP5eQg1I3XYv4L3uvr1cb
 n3O0KkJkdRQodgDPA62E9z99fQakU7DVbuIJQDzE6y//kcw0G/SQWGkPlFVEKWY80FuwafMHV9O
 aeGVWppRrL5CHyb1y0TGcrFpFAuavp1Kq8zIciUjAaqJOQ8qp1hp7HT94PPQGBJTaNOrGbezpSM
 Gk9yN0J++JUQFcvG4fp/szXKpeYnOnL+1Mhj2cdyhai9lvVTOcFDtVidighEL/oTtXkX51yt/vY
 pihLX0tPII5Z2nJ1J5JQ0dsYzGWf/XgAEbDtjiJ7gt3jTEjlJ5sZRGDEeApMfpajW00aYiFI00d
 ggwQo6Ymu6wMqvWUwIVef5iZuofsop+0=
X-Received: by 2002:a17:90b:33c8:b0:3bb:bc0e:24a1 with SMTP id
 98e67ed59e1d1-3bbbc0e27f6mr17757275a91.23.1798583989452; 
 Tue, 29 Dec 2026 14:39:49 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:635a:5287:b279:38c8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm26725569a91.2.2026.12.29.14.39.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:39:49 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Tue, 29 Dec 2026 14:39:38 -0800
Subject: [PATCH RFC next 08/10] bootstd: add a dhcpv6 label and defer
 DHCPv6 EFI downloads until boot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-bootstd-dhcp6-v1-8-14ff35b30222@wkennington.com>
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

The EFI bootmeth can only use DHCP (IPv4) to discover its boot file.
On an IPv6-only network the address and boot file URL (RFC 5970) come
from DHCPv6 instead, and dhcp6_run() already knows how to acquire the
lease and fetch HTTP or TFTP URLs under lwIP.

Add an unambiguous "dhcpv6" label selecting the Ethernet uclass with
BOOTFLOW_METHF_DHCPV6_ONLY. Using "dhcpv6" rather than "dhcp6" avoids
colliding with the existing "dhcp" label plus sequence number 6 (for
example, sandbox's ethernet6 alias).

During bootflow scanning, have the EFI bootmeth acquire the DHCPv6
lease and record the advertised bootfile URL without downloading the
payload into kernel_addr_r (matching how disk EFI bootflows defer
loading until boot). Otherwise scanning multiple network bootflows
would overwrite the shared kernel_addr_r buffer before one is booted.
In distro_efi_boot(), pin the bootflow's Ethernet interface with
ethrotate disabled, download the image via dhcp6_run(), and run it
with efi_bootflow_run().

There is no TFTP server to ask for a devicetree when the boot file is
a URL, so use the built-in devicetree. The PXE and script bootmeths
skip BOOTFLOW_METHF_DHCPV6_ONLY.

Add label tests covering both "dhcpv6" and "dhcp6" in
test/boot/bootdev.c, and end-to-end multi-interface scan/select/boot
and failover tests booting helloworld.efi in test/dm/lwip_ipv6.c.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 boot/bootdev-uclass.c      |  11 +-
 boot/bootmeth_efi.c        | 123 +++++++++++++++++++++-
 boot/bootmeth_pxe.c        |   3 +-
 boot/bootmeth_script.c     |   3 +-
 doc/usage/cmd/bootflow.rst |  12 +++
 include/bootflow.h         |   6 ++
 net/eth_bootdev.c          |   3 +
 test/boot/bootdev.c        |   9 ++
 test/dm/lwip_ipv6.c        | 251 ++++++++++++++++++++++++++++++++++++++++++++-
 9 files changed, 414 insertions(+), 7 deletions(-)

diff --git a/boot/bootdev-uclass.c b/boot/bootdev-uclass.c
index 55e1a6c4e02..40f46674dde 100644
--- a/boot/bootdev-uclass.c
+++ b/boot/bootdev-uclass.c
@@ -386,6 +386,14 @@ static int label_to_uclass(const char *label, int *seqp, int *method_flagsp)
 	const char *end;
 
 	method_flags = 0;
+	if (IS_ENABLED(CONFIG_BOOTDEV_ETH) && IS_ENABLED(CONFIG_CMD_DHCP6) &&
+	    !strcmp("dhcpv6", label)) {
+		*seqp = -1;
+		if (method_flagsp)
+			*method_flagsp = BOOTFLOW_METHF_DHCPV6_ONLY;
+
+		return UCLASS_ETH;
+	}
 	seq = trailing_strtoln_end(label, NULL, &end);
 	len = end - label;
 	if (!len)
@@ -839,7 +847,8 @@ int bootdev_hunt(const char *spec, bool show)
 			  (int)max(strlen(name), len), spec, name);
 		if (spec && strncmp(spec, name, max(strlen(name), len))) {
 			if (info->uclass != UCLASS_ETH ||
-			    (strcmp("dhcp", spec) && strcmp("pxe", spec)))
+			    (strcmp("dhcp", spec) && strcmp("pxe", spec) &&
+			     strcmp("dhcpv6", spec)))
 				continue;
 		}
 		ret = bootdev_hunt_drv(info, i, show);
diff --git a/boot/bootmeth_efi.c b/boot/bootmeth_efi.c
index b315f41d870..7b4f1b44e05 100644
--- a/boot/bootmeth_efi.c
+++ b/boot/bootmeth_efi.c
@@ -50,7 +50,7 @@ static bool bootmeth_uses_network(struct bootflow *bflow)
 {
 	const struct udevice *media = dev_get_parent(bflow->dev);
 
-	return IS_ENABLED(CONFIG_CMD_DHCP) &&
+	return (IS_ENABLED(CONFIG_CMD_DHCP) || IS_ENABLED(CONFIG_CMD_DHCP6)) &&
 	    device_get_uclass_id(media) == UCLASS_ETH;
 }
 
@@ -217,6 +217,34 @@ static int distro_efi_try_bootflow_files(struct udevice *dev,
 	return 0;
 }
 
+static int distro_efi_read_bootflow_dhcpv6(struct bootflow *bflow)
+{
+	const char *bootfile_name;
+	int ret;
+
+	/*
+	 * Discover the lease and bootfile URL without downloading the payload
+	 * into the shared kernel_addr_r buffer during scan. The image is
+	 * fetched on demand in distro_efi_boot().
+	 */
+	env_set("bootfile", NULL);
+	ret = dhcp6_run(0, NULL, false);
+	if (ret)
+		return log_msg_ret("dhc", ret);
+
+	bootfile_name = env_get("bootfile");
+	if (!bootfile_name || !*bootfile_name)
+		return log_msg_ret("bootfile_name", -ENOENT);
+	bflow->fname = strdup(bootfile_name);
+	if (!bflow->fname)
+		return log_msg_ret("fi0", -ENOMEM);
+
+	bflow->flags |= BOOTFLOWF_USE_BUILTIN_FDT;
+	bflow->state = BOOTFLOWST_READY;
+
+	return 0;
+}
+
 static int distro_efi_read_bootflow_net(struct bootflow *bflow)
 {
 	char file_addr[17], fname[256];
@@ -226,6 +254,13 @@ static int distro_efi_read_bootflow_net(struct bootflow *bflow)
 	ulong addr, fdt_addr;
 	char str[36];
 
+	if (IS_ENABLED(CONFIG_CMD_DHCP6) &&
+	    (bflow->flags & BOOTFLOWF_DHCPV6))
+		return distro_efi_read_bootflow_dhcpv6(bflow);
+
+	if (!IS_ENABLED(CONFIG_CMD_DHCP))
+		return log_msg_ret("dhc", -ENOSYS);
+
 	ret = get_efi_pxe_vci(str, sizeof(str));
 	if (ret)
 		return log_msg_ret("vci", ret);
@@ -262,11 +297,17 @@ static int distro_efi_read_bootflow_net(struct bootflow *bflow)
 	/* bootfile should be setup by dhcp */
 	bootfile_name = env_get("bootfile");
 	if (!bootfile_name)
-		return log_msg_ret("bootfile_name", ret);
+		return log_msg_ret("bootfile_name", -ENOENT);
 	bflow->fname = strdup(bootfile_name);
 	if (!bflow->fname)
 		return log_msg_ret("fi0", -ENOMEM);
 
+	if (!IS_ENABLED(CONFIG_CMD_TFTPBOOT)) {
+		bflow->flags |= BOOTFLOWF_USE_BUILTIN_FDT;
+		bflow->state = BOOTFLOWST_READY;
+		return 0;
+	}
+
 	/* read the DT file also */
 	ret = efi_get_distro_fdt_name(fname, sizeof(fname), 0);
 	if (ret == -EALREADY) {
@@ -327,6 +368,80 @@ static int distro_efi_read_bootflow(struct udevice *dev, struct bootflow *bflow)
 	return 0;
 }
 
+static int distro_efi_boot_dhcpv6(struct bootflow *bflow, ulong kernel)
+{
+	struct udevice *media = dev_get_parent(bflow->dev);
+	const char *old_act = env_get("ethact");
+	const char *old_rot = env_get("ethrotate");
+	char *saved_act = NULL, *saved_rot = NULL;
+	int ret, size;
+
+	if (!kernel)
+		kernel = image_load_addr;
+
+	if (old_act) {
+		saved_act = strdup(old_act);
+		if (!saved_act)
+			return log_msg_ret("sact", -ENOMEM);
+	}
+	if (old_rot) {
+		saved_rot = strdup(old_rot);
+		if (!saved_rot) {
+			free(saved_act);
+			return log_msg_ret("srot", -ENOMEM);
+		}
+	}
+
+	eth_set_dev(media);
+	if (eth_get_dev() != media) {
+		ret = log_msg_ret("dev", -ENODEV);
+		goto out_rot;
+	}
+	ret = env_set("ethact", media->name);
+	if (ret) {
+		ret = log_msg_ret("act", ret);
+		goto out_rot;
+	}
+	ret = env_set("ethrotate", "no");
+	if (ret) {
+		ret = log_msg_ret("rot", ret);
+		goto out_rot;
+	}
+
+	env_set("bootfile", bflow->fname);
+	ret = dhcp6_run(kernel, NULL, true);
+	env_set("ethrotate", saved_rot);
+	free(saved_rot);
+	saved_rot = NULL;
+	if (ret) {
+		ret = log_msg_ret("dhc", ret);
+		goto out_act;
+	}
+
+	size = env_get_hex("filesize", -1);
+	if (size <= 0) {
+		ret = log_msg_ret("sz", -EINVAL);
+		goto out_act;
+	}
+	bflow->size = size;
+	bflow->buf = map_sysmem(kernel, size);
+
+	if (efi_bootflow_run(bflow))
+		ret = log_msg_ret("run", -EINVAL);
+
+out_act:
+	env_set("ethact", saved_act);
+	eth_set_current();
+	free(saved_act);
+
+	return ret;
+
+out_rot:
+	env_set("ethrotate", saved_rot);
+	free(saved_rot);
+	goto out_act;
+}
+
 static int distro_efi_boot(struct udevice *dev, struct bootflow *bflow)
 {
 	ulong kernel, fdt;
@@ -344,7 +459,9 @@ static int distro_efi_boot(struct udevice *dev, struct bootflow *bflow)
 		 */
 		if (bflow->flags & ~BOOTFLOWF_USE_BUILTIN_FDT)
 			fdt = bflow->fdt_addr;
-
+	} else if (IS_ENABLED(CONFIG_CMD_DHCP6) &&
+		   (bflow->flags & BOOTFLOWF_DHCPV6)) {
+		return distro_efi_boot_dhcpv6(bflow, kernel);
 	}
 
 	if (efi_bootflow_run(bflow))
diff --git a/boot/bootmeth_pxe.c b/boot/bootmeth_pxe.c
index f6e95b03fad..363304e6587 100644
--- a/boot/bootmeth_pxe.c
+++ b/boot/bootmeth_pxe.c
@@ -32,7 +32,8 @@ static int extlinux_pxe_check(struct udevice *dev, struct bootflow_iter *iter)
 	if (ret)
 		return log_msg_ret("net", ret);
 
-	if (iter->method_flags & BOOTFLOW_METHF_DHCP_ONLY)
+	if (iter->method_flags &
+	    (BOOTFLOW_METHF_DHCP_ONLY | BOOTFLOW_METHF_DHCPV6_ONLY))
 		return log_msg_ret("dhcp", -ENOTSUPP);
 
 	return 0;
diff --git a/boot/bootmeth_script.c b/boot/bootmeth_script.c
index cd50977cc40..c2b872598f2 100644
--- a/boot/bootmeth_script.c
+++ b/boot/bootmeth_script.c
@@ -26,7 +26,8 @@
 static int script_check(struct udevice *dev, struct bootflow_iter *iter)
 {
 	/* This works on block devices, network devices and SPI Flash */
-	if (iter->method_flags & BOOTFLOW_METHF_PXE_ONLY)
+	if (iter->method_flags &
+	    (BOOTFLOW_METHF_PXE_ONLY | BOOTFLOW_METHF_DHCPV6_ONLY))
 		return log_msg_ret("pxe", -ENOTSUPP);
 
 	return 0;
diff --git a/doc/usage/cmd/bootflow.rst b/doc/usage/cmd/bootflow.rst
index 01e7eff300b..15dfdffa804 100644
--- a/doc/usage/cmd/bootflow.rst
+++ b/doc/usage/cmd/bootflow.rst
@@ -88,6 +88,18 @@ the bootdev's parent followed by the sequence number of that parent. Sequence
 numbers are typically set by aliases, so if you have 'mmc0' in your devicetree
 alias section, then `mmc0` refers to the bootdev attached to that device.
 
+For Ethernet bootdevs, special labels select the network protocol:
+
+- `pxe`: PXE boot over IPv4
+- `dhcp`: DHCP boot over IPv4 (EFI and script bootmeths)
+- `dhcpv6`: DHCPv6 boot over IPv6 (EFI bootmeth, when `CONFIG_CMD_DHCP6` is
+  enabled). The label is spelled `dhcpv6` rather than `dhcp6` so it does not
+  collide with `dhcp` on Ethernet device sequence number 6.
+
+When scanning with `dhcpv6`, the EFI bootmeth acquires a DHCPv6 lease and
+records the advertised bootfile URL without downloading the image into
+`kernel_addr_r` until the bootflow is booted.
+
 
 bootflow list
 ~~~~~~~~~~~~~
diff --git a/include/bootflow.h b/include/bootflow.h
index 3df022f9aa3..ef9e3746011 100644
--- a/include/bootflow.h
+++ b/include/bootflow.h
@@ -50,11 +50,15 @@ enum bootflow_state_t {
  * @BOOTFLOWF_STATIC_BUF: Indicates that @bflow->buf is statically set, rather
  *	than being allocated by malloc().
  * @BOOTFLOWF_USE_BUILTIN_FDT : Indicates that current bootflow uses built-in FDT
+ * @BOOTFLOWF_DHCPV6: Indicates that a network bootflow is to be read and booted
+ *	using DHCPv6 instead of DHCP. This is set by the Ethernet bootdev when
+ *	the "dhcpv6" label is used
  */
 enum bootflow_flags_t {
 	BOOTFLOWF_USE_PRIOR_FDT	= 1 << 0,
 	BOOTFLOWF_STATIC_BUF	= 1 << 1,
 	BOOTFLOWF_USE_BUILTIN_FDT	= 1 << 2,
+	BOOTFLOWF_DHCPV6	= 1 << 3,
 };
 
 /**
@@ -206,12 +210,14 @@ enum bootflow_iter_flags_t {
  * @BOOTFLOW_METHF_SINGLE_UCLASS: Scan all bootdevs in this one uclass (used
  * with things like "mmc"). If this is not set, then the bootdev has an integer
  * value in the label (like "mmc2")
+ * @BOOTFLOW_METHF_DHCPV6_ONLY: Only use DHCPv6 (EFI)
  */
 enum bootflow_meth_flags_t {
 	BOOTFLOW_METHF_DHCP_ONLY	= 1 << 0,
 	BOOTFLOW_METHF_PXE_ONLY		= 1 << 1,
 	BOOTFLOW_METHF_SINGLE_DEV	= 1 << 2,
 	BOOTFLOW_METHF_SINGLE_UCLASS	= 1 << 3,
+	BOOTFLOW_METHF_DHCPV6_ONLY	= 1 << 4,
 };
 
 enum {
diff --git a/net/eth_bootdev.c b/net/eth_bootdev.c
index 5d567266416..b52e6b17930 100644
--- a/net/eth_bootdev.c
+++ b/net/eth_bootdev.c
@@ -86,6 +86,9 @@ static int eth_get_bootflow(struct udevice *dev, struct bootflow_iter *iter,
 		goto out;
 	}
 
+	if (iter->method_flags & BOOTFLOW_METHF_DHCPV6_ONLY)
+		bflow->flags |= BOOTFLOWF_DHCPV6;
+
 	/* See distro_pxe_read_bootflow() for the standard impl of this */
 	log_debug("dhcp complete - reading bootflow with method '%s'\n",
 		  bflow->method->name);
diff --git a/test/boot/bootdev.c b/test/boot/bootdev.c
index f1c1f61bead..3dcb09d6dec 100644
--- a/test/boot/bootdev.c
+++ b/test/boot/bootdev.c
@@ -116,6 +116,15 @@ static int bootdev_test_labels(struct unit_test_state *uts)
 	ut_assertok(bootdev_find_by_label("dhcp", &dev, &mflags));
 	ut_asserteq(BOOTFLOW_METHF_SINGLE_UCLASS | BOOTFLOW_METHF_DHCP_ONLY,
 		    mflags);
+	/* dhcp6 still means dhcp on Ethernet device 6, not DHCPv6 */
+	ut_assertok(bootdev_find_by_label("dhcp6", &dev, &mflags));
+	ut_asserteq(BOOTFLOW_METHF_DHCP_ONLY, mflags);
+	ut_asserteq_str("eth@10004000", dev_get_parent(dev)->name);
+	if (IS_ENABLED(CONFIG_CMD_DHCP6)) {
+		ut_assertok(bootdev_find_by_label("dhcpv6", &dev, &mflags));
+		ut_asserteq(BOOTFLOW_METHF_SINGLE_UCLASS |
+			    BOOTFLOW_METHF_DHCPV6_ONLY, mflags);
+	}
 
 	/* Check invalid uclass */
 	ut_asserteq(-EPFNOSUPPORT,
diff --git a/test/dm/lwip_ipv6.c b/test/dm/lwip_ipv6.c
index b767137fe5c..22b5dae35d2 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -1,10 +1,13 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Copyright 2026 James Hilliard <james.hilliard1@gmail.com> */
 
+#include <bootdev.h>
+#include <bootflow.h>
 #include <command.h>
 #include <console.h>
 #include <dm.h>
 #include <env.h>
+#include <asm-generic/sections.h>
 #include <image.h>
 #include <lmb.h>
 #include <malloc.h>
@@ -25,6 +28,8 @@
 #include <net.h>
 #include <stdio_dev.h>
 #include <time.h>
+#include <tpm_api.h>
+#include <tpm_tcg2.h>
 #include <asm/eth.h>
 #include <asm/unaligned.h>
 #include <dm/test.h>
@@ -82,10 +87,16 @@ struct ip6_test {
 	u32 lease_t2;
 	u32 lease_valid;
 	unsigned int dhcp_bad;
+	bool drop_dhcp;
 	unsigned int http_requests;
 	u16 http_syn_port;
 	struct in_addr http_syn_ip;
 	bool stop_at_http_syn;
+	const u8 *http_body;
+	size_t http_body_len;
+	size_t http_sent_end;
+	u32 http_req_ack;
+	bool http_sending;
 	unsigned int rpc_requests;
 	unsigned int unexpected_umount;
 	unsigned int sntp_requests;
@@ -489,6 +500,10 @@ static int ip6_test_dhcp_reply(struct udevice *dev, struct ip6_hdr *ip)
 				get_unaligned_be32(query) & 0xffffff;
 		}
 		test->dhcp_solicits++;
+		if (test->drop_dhcp) {
+			timer_test_add_offset(60000);
+			return 0;
+		}
 		if (test->solmax && test->dhcp_solicits == 10)
 			console_in_puts("\x03");
 		if (test->solmax && test->dhcp_solicits > 2)
@@ -633,6 +648,48 @@ static int ip6_test_dhcp_reply(struct udevice *dev, struct ip6_hdr *ip)
 	return ip6_test_udp(dev, ip, 547, reply, p - reply);
 }
 
+static int ip6_test_http_send_body(struct udevice *dev, struct ip6_hdr *ip,
+				   struct ip6_test *test, size_t offset)
+{
+	u8 *tcp = (void *)(ip + 1), packet[20 + 1024] = {};
+	char hdr[96];
+	ip6_addr_t src, dst;
+	size_t hdr_len, total, chunk, copied = 0;
+
+	hdr_len = snprintf(hdr, sizeof(hdr),
+			   "HTTP/1.1 200 OK\r\nContent-Length: %zu\r\n"
+			   "Connection: close\r\n\r\n", test->http_body_len);
+	total = hdr_len + test->http_body_len;
+	if (offset >= total) {
+		test->http_sending = false;
+		return 0;
+	}
+	chunk = min_t(size_t, 1024, total - offset);
+	if (offset < hdr_len) {
+		size_t n = min(chunk, hdr_len - offset);
+
+		memcpy(packet + 20, hdr + offset, n);
+		copied = n;
+	}
+	if (copied < chunk)
+		memcpy(packet + 20 + copied,
+		       test->http_body + (offset + copied - hdr_len),
+		       chunk - copied);
+	memcpy(packet, tcp + 2, 2);
+	memcpy(packet + 2, tcp, 2);
+	put_unaligned_be32(1001 + offset, packet + 4);
+	put_unaligned_be32(test->http_req_ack, packet + 8);
+	packet[12] = 5 << 4;
+	packet[13] = offset + chunk == total ? 0x19 : 0x18;
+	put_unaligned_be16(32768, packet + 14);
+	test->http_sent_end = offset + chunk;
+	test->http_sending = offset + chunk < total;
+	ip6_addr_copy_from_packed(src, ip->dest);
+	ip6_addr_copy_from_packed(dst, ip->src);
+	return ip6_test_reply(dev, &src, &dst, packet, 20 + chunk,
+			      IP6_NEXTH_TCP, false);
+}
+
 static int ip6_test_http_reply(struct udevice *dev, struct ip6_hdr *ip)
 {
 	struct ip6_test *test = ((struct eth_sandbox_priv *)dev_get_priv(dev))->priv;
@@ -655,6 +712,8 @@ static int ip6_test_http_reply(struct udevice *dev, struct ip6_hdr *ip)
 	put_unaligned_be16(32768, packet + 14);
 	if (tcp[13] & 2) {
 		test->http_syn_port = get_unaligned_be16(tcp + 2);
+		test->http_sending = false;
+		test->http_sent_end = 0;
 		put_unaligned_be32(1000, packet + 4);
 		put_unaligned_be32(seq + 1, packet + 8);
 		packet[13] = 0x12;
@@ -668,11 +727,21 @@ static int ip6_test_http_reply(struct udevice *dev, struct ip6_hdr *ip)
 		     !strnstr((char *)tcp + header, test->http_target, len - header)))
 			return -EINVAL;
 		test->http_requests++;
+		test->http_req_ack = seq + len - header;
+		if (test->http_body)
+			return ip6_test_http_send_body(dev, ip, test, 0);
 		put_unaligned_be32(1001, packet + 4);
-		put_unaligned_be32(seq + len - header, packet + 8);
+		put_unaligned_be32(test->http_req_ack, packet + 8);
 		packet[13] = 0x19;
 		memcpy(packet + 20, reply, reply_len);
 		size += reply_len;
+	} else if ((tcp[13] & 0x10) && test->http_sending) {
+		u32 ack = get_unaligned_be32(tcp + 8);
+
+		if (ack == 1001 + test->http_sent_end)
+			return ip6_test_http_send_body(dev, ip, test,
+						       test->http_sent_end);
+		return 0;
 	} else {
 		return 0;
 	}
@@ -2839,6 +2908,186 @@ static int dm_test_lwip_ip6_dhcp(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_lwip_ip6_dhcp, UTF_SCAN_FDT | UTF_CONSOLE);
 
+#if CONFIG_IS_ENABLED(WGET) && IS_ENABLED(CONFIG_CMD_BOOTFLOW) && \
+	IS_ENABLED(CONFIG_BOOTMETH_EFILOADER) && \
+	CONFIG_IS_ENABLED(CMD_BOOTEFI_HELLO)
+static int ip6_test_start_tpm2(void)
+{
+	struct udevice *dev;
+
+	if (!IS_ENABLED(CONFIG_EFI_TCG2_PROTOCOL))
+		return 0;
+
+	/*
+	 * DM tests recreate the driver model tree between runs, while
+	 * efi_tcg2_register() runs only once in efi_init_obj_list(). Start
+	 * the fresh TPMv2 device so PE measurement succeeds on flat tree.
+	 */
+	if (tcg2_platform_get_tpm2(&dev))
+		return 0;
+
+	return tpm_auto_start(dev);
+}
+
+static bool ip6_console_saw(const char *needle)
+{
+	char line[256];
+	bool found = false;
+
+	while (console_record_readline(line, sizeof(line)) >= 0) {
+		if (strstr(line, needle))
+			found = true;
+	}
+
+	return found;
+}
+
+/*
+ * Check that scanning two DHCPv6 interfaces defers downloads until boot so
+ * neither overwrites kernel_addr_r, and that booting the first bootflow
+ * selects its own interface and executes the downloaded EFI image.
+ */
+static int ip6_test_bootflow(struct unit_test_state *uts, struct ip6_test *test)
+{
+	const u8 *efi = (const u8 *)__efi_helloworld_begin;
+	size_t efi_len = __efi_helloworld_end - __efi_helloworld_begin;
+	struct ip6_test test1 = {};
+	struct udevice *eth0, *eth1;
+	struct bootflow *bflow;
+	int ret = 0;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_ETH, "eth@10002000",
+					      &eth0));
+	ut_assertok(uclass_get_device_by_name(UCLASS_ETH, "eth@10003000",
+					      &eth1));
+	ut_assertok(bootdev_setup_for_dev(eth0, "eth_bootdev"));
+	ut_assertok(bootdev_setup_for_dev(eth1, "eth_bootdev"));
+
+	test->rapid = true;
+	test->lease_addr = "2001:db8:1::121";
+	test->boot_url = "http://[fe80::2]:8080/efi0";
+	test->http_host = "Host: [fe80::2]:8080\r\n";
+	test->http_target = "GET /efi0 HTTP/1.";
+	test->http_body = efi;
+	test->http_body_len = efi_len;
+
+	test1.rapid = true;
+	test1.lease_addr = "2001:db8:1::122";
+	test1.boot_url = "http://[fe80::2]:8080/efi1";
+	test1.http_host = "Host: [fe80::2]:8080\r\n";
+	test1.http_target = "GET /efi1 HTTP/1.";
+
+	sandbox_eth_set_priv(1, &test1);
+	sandbox_eth_set_tx_handler(1, ip6_test_tx);
+
+	ut_assertok(env_set("ethact", "eth@10004000"));
+	ut_assertok(env_set("ethrotate", "yes"));
+	ut_assertok(run_command("bootflow scan -l dhcpv6", 0));
+
+	/* Scan acquired leases on both ports without downloading payloads */
+	ut_asserteq(1, test->dhcp_solicits);
+	ut_asserteq(1, test1.dhcp_solicits);
+	ut_asserteq(0, test->http_requests);
+	ut_asserteq(0, test1.http_requests);
+	ut_asserteq_str("yes", env_get("ethrotate"));
+
+	ut_assertok(bootflow_first_glob(&bflow));
+	ut_asserteq_str("eth@10002000.bootdev", bflow->dev->name);
+	ut_asserteq_str("efi", bflow->method->name);
+	ut_asserteq(BOOTFLOWST_READY, bflow->state);
+	ut_assert(bflow->flags & BOOTFLOWF_DHCPV6);
+	ut_asserteq_str(test->boot_url, bflow->fname);
+	ut_assertnull(bflow->buf);
+	ut_asserteq(0, bflow->size);
+
+	ut_assertok(bootflow_next_glob(&bflow));
+	ut_asserteq_str("eth@10003000.bootdev", bflow->dev->name);
+	ut_asserteq(BOOTFLOWST_READY, bflow->state);
+	ut_assert(bflow->flags & BOOTFLOWF_DHCPV6);
+	ut_asserteq_str(test1.boot_url, bflow->fname);
+	ut_assertnull(bflow->buf);
+	ut_asserteq(0, bflow->size);
+	ut_asserteq(-ENOENT, bootflow_next_glob(&bflow));
+
+	/* Boot the first bootflow and verify it fetches from eth0, not eth1 */
+	ut_assertok(ip6_test_start_tpm2());
+	ut_assertok(run_command("bootflow select 0", 0));
+	console_record_reset_enable();
+	run_command("bootflow boot", 0);
+	ut_assert(ip6_console_saw("Hello, world!"));
+	ut_asserteq(1, test->http_requests);
+	ut_asserteq(0, test1.http_requests);
+	ut_asserteq_str("yes", env_get("ethrotate"));
+
+	sandbox_eth_set_tx_handler(1, NULL);
+	sandbox_eth_set_priv(1, NULL);
+
+	return ret;
+}
+
+static int dm_test_lwip_ip6_bootflow(struct unit_test_state *uts)
+{
+	return ip6_test_run(uts, ip6_test_bootflow);
+}
+DM_TEST(dm_test_lwip_ip6_bootflow, UTF_SCAN_FDT | UTF_CONSOLE);
+
+/*
+ * Check that a silent first DHCPv6 interface does not rotate to the second
+ * port and that bootstd advances to the responding second interface and boots.
+ */
+static int ip6_test_bootflow_failover(struct unit_test_state *uts,
+				      struct ip6_test *test)
+{
+	const u8 *efi = (const u8 *)__efi_helloworld_begin;
+	size_t efi_len = __efi_helloworld_end - __efi_helloworld_begin;
+	struct ip6_test test1 = {};
+	struct udevice *eth0, *eth1;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_ETH, "eth@10002000",
+					      &eth0));
+	ut_assertok(uclass_get_device_by_name(UCLASS_ETH, "eth@10003000",
+					      &eth1));
+	ut_assertok(bootdev_setup_for_dev(eth0, "eth_bootdev"));
+	ut_assertok(bootdev_setup_for_dev(eth1, "eth_bootdev"));
+
+	test->drop_dhcp = true;
+
+	test1.rapid = true;
+	test1.lease_addr = "2001:db8:1::122";
+	test1.boot_url = "http://[fe80::2]:8080/hello.efi";
+	test1.http_host = "Host: [fe80::2]:8080\r\n";
+	test1.http_target = "GET /hello.efi HTTP/1.";
+	test1.http_body = efi;
+	test1.http_body_len = efi_len;
+
+	sandbox_eth_set_priv(1, &test1);
+	sandbox_eth_set_tx_handler(1, ip6_test_tx);
+
+	ut_assertok(ip6_test_start_tpm2());
+	ut_assertok(env_set("ethrotate", "yes"));
+	console_record_reset_enable();
+	ut_assertok(run_command("bootflow scan -lb dhcpv6", 0));
+
+	ut_assert(ip6_console_saw("Hello, world!"));
+	ut_assert(test->dhcp_solicits >= 1);
+	ut_asserteq(0, test->http_requests);
+	ut_asserteq(2, test1.dhcp_solicits);
+	ut_asserteq(1, test1.http_requests);
+	ut_asserteq_str("yes", env_get("ethrotate"));
+
+	sandbox_eth_set_tx_handler(1, NULL);
+	sandbox_eth_set_priv(1, NULL);
+
+	return 0;
+}
+
+static int dm_test_lwip_ip6_bootflow_failover(struct unit_test_state *uts)
+{
+	return ip6_test_run(uts, ip6_test_bootflow_failover);
+}
+DM_TEST(dm_test_lwip_ip6_bootflow_failover, UTF_SCAN_FDT | UTF_CONSOLE);
+#endif
+
 #if CONFIG_IS_ENABLED(WGET_CACERT) || CONFIG_IS_ENABLED(WGET_BUILTIN_CACERT)
 static int ip6_test_dhcp_https_scheme(struct unit_test_state *uts, struct ip6_test *test)
 {

-- 
2.98.0.rc2.307.g244b56dba8-goog

