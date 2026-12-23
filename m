Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C87606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 07:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SfuZz2AD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aun8ox+5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AF74380EB3;
	Wed, 23 Dec 2026 07:54:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BrOz0tzZIrE3; Wed, 23 Dec 2026 07:54:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C1C1580E96
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798012448;
	b=mnhvSGHy6HLj+H7CpHII/wyXDXa9dQxEUeR/vVNTBpczdkE/A5u0Ke22hl1G1FDJ/rTK
	 xFjmYZdXQ+rUK0p08e3JU9kHLyFx0r4xiWyGC9G3sZa+mKHBDsgJ/77XWsITQ/exERhvs
	 ZHH04eKCDyOSi5yl3vN8e0UqjMB+mE1CdZsenlASoKNYiSpX655px9puDpqh1uJ88jtby
	 fL9IfBTshmuqtY6My7M7+ERAZeeMl3Gj/1tlf/OFadA6NZMcEueZrOAxAXmVwwO5ORfkm
	 0w1JX4IJHV+M/aTXzZI6QU2ERPgSX349aOgScbPfT2rsgHt9aQQ1YuxqQIlWIGK1UCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798012448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kedwyaftIENZias4OhaGxO4h66DDaT67D0f9pcfdxOM=;
	b=fyQXaMOjym3av0NW2z/gCn+HcQMeX7Cvni4rmlbkkWgXeaAt4AiTM3z7V5oELj+LKL4E
	 X8buo9Hx2rCBL0s3w+AMsZDuiEFZ5P583jI0NNTMASIZSmhLOhB7x5b1S8CwoFrIHoceJ
	 vAjwNZGAZLe7SvtntIKWuZoGjjP5JvnSSgA51mED8gc8MDEQyhYLAbZfhUZQwrDQ+Hp90
	 IOgYvZB6Li9/UErXLV0MYd8O6zEoJODB1vJkEtfbaHWj1e3tBSgt0yKiQm9AS6GUjM0gh
	 xUDJ7b3Hy85CiM7GtkBUMNbGRGDIuaLIgwoPKRqW+Jc03CapX2X5aoOzUmrYiyKh68g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798012448;
	bh=kedwyaftIENZias4OhaGxO4h66DDaT67D0f9pcfdxOM=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SfuZz2ADESatvQUhCrS5W/DRi4Fep4yaB9U+S/VmX8/XGIrSeQcWJIwKczrhPvVr5
	 622L4U7mWoeWsV2lPPGctKBzVNc3I50AuN1CCE233v/vfEopBThaIVSXEF10vjvk7S
	 7wxqeea5iwjM86OYn5hTuIGebvpf18ChcrhbmLdFq3iUVyRfwkBj4ObBi2x4IBEy/J
	 B8h1rpSSFI1YkWhjbeLxmkzaThNQX5GnD+pkT41EkiO0+zkJhzpYBG2+HJl6htyOhM
	 f0TXH1rhegR5ZPgpNoI76qligoU1BI2n996oxJbsxReJ/00WYNDZMm37bI6E69d6o7
	 sDOuFIfoGyPzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1C1580E96;
	Wed, 23 Dec 2026 07:54:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 249E53FF
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 162396073D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ydKhInuKod5J for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 07:54:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 74934606D3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Aun8ox+5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 74934606D3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:54:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B8D260F84;
 Wed, 23 Dec 2026 07:54:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970C61F000D9;
 Wed, 23 Dec 2026 07:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798012443;
 bh=kedwyaftIENZias4OhaGxO4h66DDaT67D0f9pcfdxOM=;
 h=From:Subject:Date:To:Cc;
 b=Aun8ox+5t++XJsMnPecEkSFOyhi7gNjNYmsRTRM8EtawAcCSmROtdAu7Kf4RA/RZT
 h+fiy13FqIT0rfNCTky0fnKX5cYArobN58thXfWbKKSp7jbAguYfyMA1do8Wj0MLBu
 yN7vG7W08FdLKapSVuDYqftudEwX6fjYl91ykDiHu0XMapDHLYjqHV5XGnorcPxq8f
 Bcu3420wIVzoyxclZsu8poKPPIh/nBIO5J4bfDjEWtHi4zH+HrkYNP4ReL7H3y4O0M
 0M/3QL+gLM9rdBzz0233nngA7WUTqnUjZI2E3HS9eBLqDskTLapqnFR0ylQR80gZgP
 R/Du9kdYRl0tA==
From: Yixun Lan <dlan@kernel.org>
Subject: [PATCH v2 0/2] mmc: spacemit: add two improvements
Date: Wed, 23 Dec 2026 15:53:38 +0800
Message-Id: <20261223-05-spacemit-sdhci-misc-fix-v2-0-613bedf1a101@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4V07Zh2SAm48j8MC2gHGJVHOkg0h
 H+3aNy6PDc356xKKDCJOiWrCrSw8DhEwEOiXFcNLQH7yAo1ZgYNgrYgU+Wo5xnEd46hZ3HQ8BO
 0R+MLnWYWrYqCKVCcP/JL+WV51Fdy827cHx3LPIbXp76Y/fcLpf9CiwENWNvKusbmaV6cbxQGu
 h/H0Kpy27Y3BsN5JdcAAAA=
X-Change-ID: 20261212-05-spacemit-sdhci-misc-fix-0d21d9036525
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: E Shattow <e@freeshell.de>, Anand Moon <linux.amoon@gmail.com>, 
 Eric Chung <eric.chung@riscstar.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 Dave Klotz <DaveWK225@protonmail.com>, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=752; i=dlan@kernel.org;
 h=from:subject:message-id; bh=xqQF8vW9TwW6BVJC3mPw5B5hoCxfTwvS4GAKlkGr8Bk=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrK34ND9clSmo7VGYV+XtcyfiAAyhmt0x2NxAJ1
 f3JZtdqiAqJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCayt+DRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+1QZhAAmLwIqR4YCJKc0y1aUom8EMuFz/ZaoMGA+e/vSbWmp3v02zkipMbl8
 qM8oB/kC5RSf4xlvbOdvUeFfAQzP7G43jV2UWurJS6dFxjoEjWe4i7TDn7gK9x8aDI9FapqTzpv
 cBdY7JT8z12y8MpntMnCwv0RtcEjwQ0N13nbaMzyt5a90pSFaprAlgyDtBygptROSQ44ZNg4AhA
 B83VIt+dgx02slq6A8r6f7HsxQgKVeY6dB9ysbuPu5/ph5J2SmMJ0wCXDjWm2Ep0tvDd1VcZ4Gr
 /8s0MQ6oVy0PHVx0x98S6YvaoIAk9S7+MzST4RX66UhfGcun45hwt9aei2da5qSHk9h6qE2YHl5
 j4yDajVuIGqjwFjtFAy2/hyKIXlhFRXQOifhCtruLr7orYrZOyyafFgQ+g/2VfeKbx+StG+dbIb
 bMsmdf0gDJd2j+xYKDPSa2Nhu1NPyCBlAqDH10nc11fLrXMiizq0GjBjBW5SwGMTL+5/JMzAljW
 Guc8icimWxmw+Gbd3NI+m9HvD3xg9Z/0UX/POY2qUqccMYqtptS21js8uwyDI0QSFH6eJGC1aLM
 AlWsrK5fXus9mXyCLjQVV2zGTWtn3JvRer3f8Ev4GHnVf6qj5fmjuQdMQKLRq0HOay4C6Oea53d
 rjFZyToq4Lh6n9FzPagWAfoj4kuzhI=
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These two patches are quite independent, first one add support for
MMC_HS_52 and MMC_DDR_52, second one enable CMD23 support.

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Changes in v2:
- rephrase commit message for patch 2
- collect revew tag
- Link to v1: https://patch.msgid.link/20261213-05-spacemit-sdhci-misc-fix-v1-0-2b5a5cf58389@kernel.org

---
Yixun Lan (2):
      mmc: spacemit: configure tx clock
      mmc: spacemit: Advertise CMD23 capability

 drivers/mmc/spacemit_sdhci.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)
---
base-commit: e6b2e81e44a2945881c2f7982f9fdc49c4b796e0
change-id: 20261212-05-spacemit-sdhci-misc-fix-0d21d9036525

Best regards,
--  
Yixun Lan <dlan@kernel.org>

