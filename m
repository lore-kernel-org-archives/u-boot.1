Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 344EE606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 07:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PDRXCh0w;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQ8XIcmS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0D95360AA0;
	Fri, 25 Dec 2026 07:53:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K2PFMjJMl0Qx; Fri, 25 Dec 2026 07:53:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5DDDC60A58
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798185211;
	b=TWgV//F5/NZMtEIH2/twEUKwQK/IQSk8oacz8KiO8HFOY+3pS/aJDKuS93ZJECuPy4Qb
	 R6jhQObdfmEfMEO8rA1XITwgV5BBmU+AhD90ropUuEO6d/0DJE/5zvEMHofRK0ssbSnWf
	 5hhR/OIKlcOB3piiWSX7FB4sTyfeV+Usn4Agnn47Y7/SnEvytPVWk8hWzfIWCPbRoy9La
	 FD+oHgca+/dorGvXcIDj3Ydfe9Fz2pY/fb3+q3S2PoaLI4CYYKuuPo7llqwvdtZtLhmkb
	 0lde/n5AhMbSwEIIV5jGvvgHoxHanrrIjedupLoGwWJy/WeM/BO3XgkjTme1m3TK7jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798185211;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=H4EV1mgIs3Mzg4VWZAadYqaY8FooW4MIuqRtX6hsjVc=;
	b=qPCIXFtK4WD+qc1OZeXBX27AujLGOKDm48T3CgW6UIaqjCaLT6XPDxYQvAswV5KeBUgn
	 xC7vuanyA4Csd3DQTK2D9a5YwSV66Z72hZqHtO1TlEI7QEccKdLg/PelcSvf7UspbL/C9
	 HoETSFVaLt6UzplXuY1pdvS6O3QUixIF11+E6kooU/42U2jjSVQeKGzGVizmD/kUJaqYj
	 JtDmQzeS3pDS1dgxXJkK7Tmhyvl/wfEbDXmHHpSgnDJ4sHrENDPdsIOsoER5S87Bapf7d
	 U8OEWrkiBlJbqON+wBjzgBqHN5weUq2Sy8+QbJR5UnLlP+4dBnW8z/bBLryWCdsbZfg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798185211;
	bh=H4EV1mgIs3Mzg4VWZAadYqaY8FooW4MIuqRtX6hsjVc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PDRXCh0whmKFZwDiVDHXW95pLuWdoGpDxeH9l9KLq04mpuFz1WCjFkjbu4j9gvQB/
	 nRqgrpHdIYEpsql1c2hYbZK0ttDnaJyguuOSvSJl7dm/9+wdMD6/u8V97yxZsyNsyZ
	 f4GxwVxNIJgPF5qN6DWRQ8cKYyb3V+A1EFbzYegWD/S74g+eiTkCKVuavk2cF1RSIR
	 tpcuSeaKju5sWw6oG1Fo9CiDGJYqN3N9WK2wQ/W+WCMBA3BFsBP/5ie/gYevV91m18
	 YnUU3cWe9eCZ//lgh9HR+t6g9/70PWsgJi4VfI/DlkDkIa0R/6cnkRJXu9WdunjbNX
	 nJcyKA2L9EBew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5DDDC60A58;
	Fri, 25 Dec 2026 07:53:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 504B0389
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 41F9140079
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2SOhediBXxcL for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 07:53:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8958040070
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=UQ8XIcmS
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8958040070
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2708260E9E;
 Fri, 25 Dec 2026 07:53:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAEEB1F000DA;
 Fri, 25 Dec 2026 07:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798185206;
 bh=H4EV1mgIs3Mzg4VWZAadYqaY8FooW4MIuqRtX6hsjVc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=UQ8XIcmSjbDqv4E9MBugxL+8gbStE7Y2I1IoBCOY4kyfpkw0LGGEIyjRCYYuvJCqn
 xUMtqaMJBxVBtqG3RdG0Ynx+zBAySlffs0qlS9+20GkjXT+ZU5q8r3nvIAxpcfHMER
 U2j/TEYiAmdFUgEaav7LOsc6YOewTh+WL5WJ49BV48o742SdanDUJOUxrtyer9qvi+
 RQnSxn37el0r+apZAtp9NhObUjDJUTqOAiM6pHRpZzLO2TulbKkZi8KdLQdLl04iFn
 BJqnMo1Qu3o8NwQG1dfy9eSu8A6ylbjuXYJGFJxZHaEnTdBctdO5JSQG0GLF9BFj8O
 ov9Cqp8RVnqug==
From: Yixun Lan <dlan@kernel.org>
Date: Fri, 25 Dec 2026 15:52:32 +0800
Subject: [PATCH 6/6] configs: spacemit: k3: default to use CoM260
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-05-spacemit-sdhci-com260-v1-6-76fd472c3536@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=777; i=dlan@kernel.org;
 h=from:subject:message-id; bh=j0M5kyrtB1RW7J3m9Fdd+IhDP0wLJq/sSZEdvL1A/gE=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrLiDh9ee9XVvAoRxazA8SXTKfvtQBByxpskHdM
 K9TJfEqBy6JAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCay4g4RsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0W0A//e1/spJkDVJrSErLCICeT/+ppcrmH8z8ro05DAp8Y2bnCnbHSGdS8Q
 1s+hSOPNifRbpXCn6eBLDtEdjBHuhu+PKgEFikv2253knvRTroyXx/xOjAZonCOFQZJw/z+qzjO
 X6LEKNDMATm/FU/xUe0H5bboGBwl+3LdHZ+vmJMNlrtquP0rwTCsby7zJvg5fEO6PuDAu4KYKcV
 EVubHhAnh/yRZpkXcStCM5VEMPGiGLTFnsvoO/fsuJ7wGfox7pv8aGQDVmvkLcbYiIkxlbs/wt8
 8wg35Swj6cXHZL+s/okNI7OzG0WEuh/KmhUJkD58LH6AHWTsaG9z9V2Oj/UO9cvlkBfW+gc6d1G
 E7yF6/RMZ4Y2AA1mH8K5mRle/EN45IidhK7n4H5uK4swvqyCUnPIrsYoJw5tfGRWqCsdBWfWAS5
 zcGNwRarRsyEOJMQqD1rtvaHd7RPo6zep5U0ah3xyoHJvZJaCjm5C/0T0W22Bk3ETY9yf6IwxiW
 KuctKBbt8ohBzdZXnP2728UBTebEP/cQNTOfPc7lBrjg4VV1It2g6UrpL/WQRdwcWFS5qLZqNi/
 7XkSv8A1/6ohL4cvdjnjH2yqasLd9LZ9zWdB/02fwD39hsk5eltPjkuPj9Ld+WvKKJ84o115Jtb
 NKFv7ZTsqeKUYYR4V0YhARfSVGAsus=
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch default dts to CoM260-IFX board for testing
Micro SD card.

Signed-off-by: Yixun Lan <dlan@kernel.org>

---
 Only provide this patch for testing purpose.
---
 configs/spacemit_k3_defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index 125f132f166..105f620419c 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -9,7 +9,7 @@ CONFIG_ENV_OFFSET=0xa0000
 CONFIG_DM_GPIO=y
 CONFIG_SPL_TEXT_BASE=0xc0801000
 CONFIG_SPL_DM_SPI=y
-CONFIG_DEFAULT_DEVICE_TREE="spacemit/k3-pico-itx"
+CONFIG_DEFAULT_DEVICE_TREE="spacemit/k3-com260-ifx"
 CONFIG_SPL_SYS_MALLOC_F_LEN=0x20000
 CONFIG_SPL_MMC=y
 CONFIG_SPL_STACK=0xc0880000

-- 
2.56.1

