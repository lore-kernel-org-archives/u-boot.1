Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C65606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aCRgy7W4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R0CEjiDi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9164F81E83;
	Tue,  1 Dec 2026 21:31:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tFt3e5LUPCTa; Tue,  1 Dec 2026 21:31:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AA0D881E73
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160684;
	b=sX9liqcrXutGLpqG14BuwY35ezpR1wVgV12QRBIa5eATlKnXbiXbZnkwc3O919IjqphP
	 b1ZzxQz/Fe70Gm9Zg7WXSkPd7TRgYLwVKtFBsigKM+Uj4tRNGOVRPUUDde5+GEZO/pqpp
	 94CVi07RGTptZx2Gw2zeegKJ4FP3YVQSuwkWlJDXYr3Z3kfVQQiEOY4sOvtNVdmBwIVXE
	 rWKhGbRPL+UFLzMQ2dfGZZOV82BiYKfEPgq3oBsl5ffbYVIYbmbwlYNgJrfa6vlGo6+1R
	 w16Ephz91BAD7/wfBsw3iC/BU/9EgncbyNp287VHrHDagq/zOFfmW2JJHlTKULITztw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160684;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=pmHWaFOqR8f4Xd6IGNtXwWbyuiCNfi3sgn/3dkDpWxA=;
	b=VhKAk+sEIgjaHI0/ItlLbcXRlsN2MxYoB7me9BOsTvTEx8nbadocf7uS3Ivu4gvfX0uq
	 PdnmwsN9NtrVHIA1LMLu1rG0GncQ04f7KCzHqZOEhgcs9QWBHMwedSfNPeQJybmG1gdF+
	 p2pF7pV2UQMLA3Ds3hgFoazK5S8gBPCQZlQdQdHWLZuAFRm92shzcMMRda1JaL3TyCxen
	 gJPDnlp3/kY+UlEbxxptuNU3UJowWJDLOw1c2rPGozkMGwAZ6dyW7z1TjBy8bUE1eTc3f
	 CuuV7zIqp1cR1esKJjczHLcXjMtvr6tHesTIzX0akaFSxyH8KawPoo+k7/i8O2ELfEg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160684;
	bh=pmHWaFOqR8f4Xd6IGNtXwWbyuiCNfi3sgn/3dkDpWxA=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=aCRgy7W4J+6fG4diKIq43H3YLZplwrh/GWcZORl219n0/BtWEkeasWZRBRKGeP4iO
	 Uw0VQq+JuAyMh3KubjaOAdpSm6XPeHig53xQXfVjfM7T8iZbKOFxEIt1ZlBpW0kjFw
	 kvsQHJBn0ShuOrqJ8828H7xybcJIMWoQOm40DGgUmN8ULLkUTb4VBYJos3WSEw60kH
	 X3m86GzxhVL0iQ1iwoqkyd+ZG38TgUAPVkCXqBSf35quhB2g4TbG0AIQt3PDgPH2dq
	 QE2RpebeWPYcuLPIBkNg6tsH6TgOv+KHzrJw94fxi76TJOzJK3PSm4/MnCYA4ODBDH
	 eR27jX715ghUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA0D881E73;
	Tue,  1 Dec 2026 21:31:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B94F0472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:31:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AAA14608BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:31:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W2emNtxxRq15 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:31:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9945B6089F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=R0CEjiDi
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9945B6089F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:31:22 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-862b090e41eso6312419a34.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160681; x=1796765481;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pmHWaFOqR8f4Xd6IGNtXwWbyuiCNfi3sgn/3dkDpWxA=;
 b=R0CEjiDiECIXrmO1a1e2oeZ48/nJLGPpGqHp4o2njfT9N2TAPE7ZMmvrOYngDldzeg
 pfR/4LdhoMJi71c3lX+eUMGt56GPGsQxViHxOXgegptLDAIIKwNM2i/OuWU2h7DkNdwj
 8+VEzHeHEv0lny6dGti0wbGr9DH7bibIPQf/qX8ua5WAIfGJgbd/EHhLURz5WRQTT0kw
 bMZBVyJ0kXzS0W00ZkP5k5cDNLn6vhIgpLrquixirVxZ6G8JeH7dL1gQqZKguUXID6BQ
 +jBFBs94HbdBo5PKRUaOoJBDNMl9gM3Nz/5/W8d7ch4ClZJbW8SNTKgq1QeFP8pIEbOM
 YRxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160681; x=1796765481;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pmHWaFOqR8f4Xd6IGNtXwWbyuiCNfi3sgn/3dkDpWxA=;
 b=euxgR8+n1bskeu42L4CBSycuba8CsIUxfFjfjDv5LLvbdQRb5OqMDkPVbt2bwF+05Y
 7JlnirNjVo5Zk05ifQLf/aOFEZHqFP2giDA1ZKlFQNvIpYkg1PRTs/ZIi4K6dEpQN56W
 6CRElUmzVkDLG5WmJjm5Civ4wtojhrn86Fhrbb9TMKrwddGuQbOMVVr8omMNHxo+8eJ4
 F3/ny2HYe7qN6Fx6tgtjzgkx1AxyrX+wTVTlwFtM/PFym5mSLr0QFdAT05BEtKNuEMZv
 Njyw5tPZtFwbweLwsYG9kBN+dy6fMQWSrtbRoAADz61ggq6jXIfoZcKD98aw2UtMxI53
 NeOQ==
X-Gm-Message-State: APuU4Z9rq26YpZE3fdBtpK54/ezU7EhBUZVmtVCyqTPno2ZzPG3DvGYY
 JofhVds8zVJX90FRc0E4ZLBvXGBepqH2aFg+qxZvvQv6acxs3/ggvOlq
X-Gm-Gg: AZFdTZdlW5v2nqVJzpJh3aIsCV5W8xrnkTgHgzcCWrM72f7wPxdMVSd5Z9S1NntFLfh
 QUzWwNM+sWnOkYcz3djz9SAijdmtMWX0UIKFfFTqi43XYrbAZZ9TJFre2aplvFrR6VAa4vUysoz
 X9tfqo379ze8+MgTd1UDb8IEM/qKVdapt/gTK3uZt12WrqhOKJD7hLDkVPWhIuZ4p+8NjHc4z+Q
 Oz0J+vinY9UFNPtmrhv4wfTsL00voghkKM2wyyATydo0Qwy8BizsuvAefkYAesHy93DQEgejbPU
 MzkabdR0a8JKyMLYxJg+3nbfYYn8aPWvhyMmpj8v678zky86e2zoHOWx3mHWvfgXxa3KZm6RrGn
 cngsOOCRS+k9UjklcMnGnfp51hQZqxt8Exog7MmY6fFS5tVwwPTf2Mcg32Sii64sJssRNciolMN
 b2MQJCGFZg+ntH9XSaeo3ZqQu/AfwY3Y4RUA1AWUNBGy8hvyuY2PtHHLwhCr8NBzNpeXc9M7T+K
 dIWv3sbeNqu75XmnysIY8N+zsfb0ONJautiIg0yrCJYGCvE8WaAVRrN8Cfq20E8NQVyZiAA1tm9
 2xcK9wzg3XjKHRwVWJ01iw8GsY669RMJV7UGZU9bXaputL10IlFzStwWL5cmS0hJ9G640uZTe2d
 j1gSETqmWmzRkq5u97bUEfbU4tf/SNckMydlZvL/+/iqYQmW08tYZzdJJLfv9RIaIYMNdFIQyDb
 fJzyQLk+gXqPEg2GUC10LHn6+qZVHqRan5zrPNy/Hh8n/mvoilx+V3O9zOjfEgEkM7vWP8y+OIX
 0A=
X-Received: by 2002:a05:6830:6f8f:b0:863:959c:7994 with SMTP id
 46e09a7af769-863959c7bcbmr15137777a34.1.1796160681339; 
 Tue, 01 Dec 2026 13:31:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168dcf38sm26675525a34.9.2026.12.01.13.31.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:31:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:31:18 -0700
Subject: [PATCH v2] net: pcap: make capture available with lwIP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-pcap-next-v2-1-7c0c79b0bde6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0Jm7RhaBIIr72FYlDqFMfw0bUUM4
 e4WPIDLl3zveyt4ckwerskKjmb2PI0R5CkB3amxJeRHZJCpLIRIK/SvZuCA/ZstWq0sjrQErCQ
 ZYZo8I1NAdK0jw8vxe69/HMUn6bCf7YuOfZjc5wjPYt/9a8wCBVJz0WWRlyrT6tYOivuzngaot
 237Ai3AgDTMAAAA
X-Change-ID: 20261109-submit-lwip-pcap-next-92ef1fb53ef6
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Ramon Fried <rfried.dev@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Johan Jonker <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The lwIP adapter has packet capture hooks, but CMD_PCAP still depends on
NET_LEGACY and the recorder is built only for the legacy stack.

Allow the command with either network stack and build the recorder from
the common network section.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase onto u-boot-net/for-next and place the recorder in the current
  shared network build section.
- Link to v1: https://patch.msgid.link/20261109-submit-lwip-pcap-next-v1-1-eb4c7657a3ca@gmail.com
---
 cmd/Kconfig  | 1 -
 net/Makefile | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/cmd/Kconfig b/cmd/Kconfig
index 894fb776eeb..c1c8c1b0757 100644
--- a/cmd/Kconfig
+++ b/cmd/Kconfig
@@ -2115,7 +2115,6 @@ config BOOTP_TIMEOFFSET
 
 config CMD_PCAP
 	bool "pcap capture"
-	depends on NET_LEGACY
 	help
 	  Selecting this will allow capturing all Ethernet packets and store
 	  them in physical memory in a PCAP formated file,
diff --git a/net/Makefile b/net/Makefile
index 929b9ae9874..bd160ca7871 100644
--- a/net/Makefile
+++ b/net/Makefile
@@ -18,7 +18,6 @@ obj-$(CONFIG_CMD_NFS)  += nfs.o
 obj-$(CONFIG_CMD_PING) += ping.o
 obj-$(CONFIG_CMD_PING6) += ping6.o
 obj-$(CONFIG_CMD_DHCP6) += dhcpv6.o
-obj-$(CONFIG_CMD_PCAP) += pcap.o
 obj-$(CONFIG_CMD_RARP) += rarp.o
 obj-$(CONFIG_CMD_SNTP) += sntp.o
 obj-$(CONFIG_CMD_TFTPBOOT) += tftp.o
@@ -44,6 +43,7 @@ obj-$(CONFIG_$(PHASE_)BOOTDEV_ETH) += eth_bootdev.o
 obj-$(CONFIG_DM_MDIO)  += mdio-uclass.o
 obj-$(CONFIG_DM_MDIO_MUX) += mdio-mux-uclass.o
 obj-$(CONFIG_CMD_NFS)  += nfs-common.o
+obj-$(CONFIG_CMD_PCAP) += pcap.o
 obj-$(CONFIG_$(PHASE_)DM_ETH) += eth_common.o
 obj-$(CONFIG_CMD_WOL) += wol-common.o
 obj-y += net-common.o

---
base-commit: 8aae0c6383a79533b790c25b7a8b0901da6ebd4e
base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
change-id: 20261109-submit-lwip-pcap-next-92ef1fb53ef6

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

