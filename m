Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157C8606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 15:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ym2Tqh4S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXUw+z8/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C777D405AA;
	Sat, 26 Dec 2026 15:22:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Cf4DFKTO4NB; Sat, 26 Dec 2026 15:22:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1B828405B0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798298575;
	b=HwFpc15JeUlNfetJrMz89DMW3PiRniK5vVRl2cFSq88W5bPzkcv40i5sWD7nS1vUM3TQ
	 X3bcoNsoN8Ljt8Z7Zmol2uujbfjPX9NtLGtw8ovlP1yuNsnYzKaRqPd+cmqguUJm0PdKm
	 Msir5U3qzlZ4QqC+kqDW0NioFHHJ56xBntH/sYMexwTYWQ4qpEYYaQ/gec8TktHL3gf5F
	 Y9xKmrQlPRWF+A7BBSUNi1DDUkDMCUwYCSdMC60VOiePWoaarALVYz6PuZisAOrzI+Pdw
	 vupIJAmSIPjZQbI6ZBqOoYj+aXJ+w++xIT6l/cYH8YgVpFHWgmrRc9fy2Exxt/1lUFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798298575;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=HwuZG0Jr3Jt4YuYy7uslKCZpWaJpcGU1S3xlhRnIul0=;
	b=NoUNnIOSMqyrOMZO8Ul48Qy9zq95W2TDRErjXU4kaJVuVA7JDLqyo3hkwJYaxyE/l4KQ
	 /3W9SPEi+zf1DurVc056aBqTg8wo9Q9KxgqEhKH1q9Utkx5Oj+X9EyeZKngba2x5yjgOb
	 RyX3+IK90ROm7qA6wQf5kjQ7O+1hPWuL3XXrFF2JmN5ytOmfVl+35UVzgNlDXKvnJqlkF
	 jUfeG5qzRNyjmGKhAgNx1j5ElFAXGodRc4XNeMEEV04N20FWswBg//ulR66ud3ImIZSJh
	 RU73w8efpQ0TYmVGMoj1oLNRfpyoRz0yUK/BiRtqrr/6jUCBk/zGv7PC9QPhUsG9sPg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798298575;
	bh=HwuZG0Jr3Jt4YuYy7uslKCZpWaJpcGU1S3xlhRnIul0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Ym2Tqh4SfJz5fyR3eJGFswEbY+p6cDMgbbftyYMbPrsEPT2wN5QSPZlAe623ZXH4x
	 pdiRwcj8Tmn3aERKn5FEE8Abd6njrJyrtHurA6SxCIiNjyOuj3PCpDBdirokGwud4K
	 je+xMtXiCWidZIacBGHmZzN7YvQnA/2sxRaf6d8K1IowJyGWb90pJYvNt/Rl0lycTi
	 XCuswjF2Qx+KdGCOAKiOjErR5Fd9uXkXlPWTfsgKRi4lbaa6KqVWGz6MqknPGzIEPn
	 wXZ2ya6abYpCsDj0zHph944Uw6jpiuIBFTbF/MxiIBSM0RmNdbAt9e9UzT6PWaRD3O
	 8I27bZYdHthag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B828405B0;
	Sat, 26 Dec 2026 15:22:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 29FCD266
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1B93180CB2
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h_KwQJblSV82 for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 23:24:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4A02A80C77
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+ricardo.pardini.net@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gXUw+z8/
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4A02A80C77
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8DE2F44084;
 Fri, 25 Dec 2026 23:24:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E9A4A1F000DA;
 Fri, 25 Dec 2026 23:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241079;
 bh=HwuZG0Jr3Jt4YuYy7uslKCZpWaJpcGU1S3xlhRnIul0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=gXUw+z8/TZZOVqgdmw/7p8v8qoqm7z7yiDLdlKiPi91P9w9wqEnhmJrgpmm4llylP
 7yS7YgCdoS/FM2LB95NHXztDmwH1qMZB5I7hPqEHmcFIeekVcEAba05/UlEYEzYK9Z
 i0UoePJEPdb+b9heAhl7BmGGJ6Yl15fmI/B5SLdez8fS/tu0jBjpxiM3EvfPGddjRU
 VfWUmJ4VmaOssoYyolUk7G8nxtQ95wiIXpxnlfXE3Xy97kE2prazrclMRZbpNTygBp
 e9/gh9FZlgyrKbiZ3pKRj0oRY0UdFccCzmgzs3nkCVHLP3xhQW9hxZYspbv0f5DKCk
 XtBQwmTi7iRQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7A04757ABF;
 Fri, 25 Dec 2026 23:24:38 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sat, 26 Dec 2026 00:24:37 +0100
Subject: [PATCH RFC 6/6] doc: rockchip: Document the download key options
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-rockchip-download-key-v1-6-8820397a9455@pardini.net>
References: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
In-Reply-To: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Quentin Schulz <u-boot@0leil.net>, Ricardo Pardini <ricardo@pardini.net>, 
 Jonas Karlman <jonas@kwiboo.se>, Johan Jonker <jbx6244@gmail.com>, 
 Tianling Shen <cnsztl@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2589;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=0wIqbt+e7nT9Rl1BFtAQ8KAfRcTdjmNXHwBhrQ6oxFQ=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrLvszmTfIFRlqCa8Us0jbwvHFDRbZuIr/Z4Vx6
 8SD/PJdmbeJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCay77MwAKCRA7Xj/jnsft
 6WCbB/9iPGh39VhA0rDXfe7hfGW772XrFjWjXgadDdLJ2sB5DCd58/oFuwnmkOlCbgBAk+GyDmp
 KLYp0YvTgyeeERsd39lRBWPqTBC+aOfwSlOfWz6EsO/Sobpd1ZzcNqzaph64Yw7xSnkJm5IHU9/
 A2gz03WO8kFQIO2c3gfr4GzfNdSTEbajIOZKu1DBT/vaEUGHNEjqWNiqNsTX617s8TLBKZwlEun
 JG1S8OtOWGOU9NNCIMJrLr4pj7iEeuZbvEE4/4V9tMC32TTgNyczEWKysNXupmXCeQsr/3CAYCw
 25L/VowRatrvzaPPePtaQg4LBWtsYrat3EaoU/2ELd2jQT1x
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 26 Dec 2026 15:22:53 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: ricardo@pardini.net
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

Describe how the download key enters MaskROM mode, the recovery-button
in /options/u-boot, the SARADC Kconfig options, the ums and rockusb
actions and the reset to MaskROM mode on hang.

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 doc/board/rockchip/rockchip.rst | 41 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/doc/board/rockchip/rockchip.rst b/doc/board/rockchip/rockchip.rst
index dd53a651c62..5a8c918a347 100644
--- a/doc/board/rockchip/rockchip.rst
+++ b/doc/board/rockchip/rockchip.rst
@@ -357,6 +357,47 @@ cannot locate any boot firmware and falls back into Mask ROM mode:
 * NAND: connect pin 8 and 9 of the NAND flash with a needle.
 * eMMC: connect the clock line to ground.
 
+Download key
+^^^^^^^^^^^^
+
+When U-Boot proper finds the download (recovery) key pressed at boot, it
+writes BOOT_BROM_DOWNLOAD to the boot mode register and resets. The first
+boot stage (e.g. the Rockchip DDR init blob) finds the flag and returns to
+the BootROM, which then enters MaskROM mode.
+
+By default the key is read from channel 1 of an ADC device named
+``saradc*``, and is pressed if the raw value is 0-30. A board can instead
+point at a button from its device tree, in its ``-u-boot.dtsi``:
+
+.. code-block:: dts
+
+        / {
+                options {
+                        u-boot {
+                                recovery-button = <&{/adc-keys/button-recovery}>;
+                        };
+                };
+        };
+
+or read the key from another SARADC channel, with a threshold that works
+for 10, 12 and 13-bit SARADCs, with ``CONFIG_ROCKCHIP_RECOVERY_ADC``,
+``CONFIG_ROCKCHIP_RECOVERY_ADC_CHANNEL`` and
+``CONFIG_ROCKCHIP_RECOVERY_ADC_MAX_MV``.
+
+Instead of resetting to MaskROM mode, the key can also export a block
+device over USB, with ``CONFIG_ROCKCHIP_RECOVERY_ACTION_UMS`` (``ums``) or
+``CONFIG_ROCKCHIP_RECOVERY_ACTION_ROCKUSB`` (``rockusb``, for rkdeveloptool)
+and the device in ``CONFIG_ROCKCHIP_RECOVERY_ACTION_ARGS`` (default
+``mmc 0``). The ``recovery-action`` (``bootrom``, ``ums`` or ``rockusb``)
+and ``recovery-action-args`` properties of ``/options/u-boot`` override
+these per board.
+
+With ``CONFIG_ROCKCHIP_HANG_TO_BROM`` and
+``CONFIG_SPL_ROCKCHIP_HANG_TO_BROM``, U-Boot proper and SPL also reset to
+MaskROM mode when they hang, e.g. when SPL cannot load the next stage.
+This gives low-level access to the board over USB after any failure, so it
+is disabled by default.
+
 Flashing
 --------
 

-- 
2.56.1


