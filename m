Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D172606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0vW+cnwM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGtMG1BV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB6166079F;
	Tue, 15 Dec 2026 09:24:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xn47OG-7p6al; Tue, 15 Dec 2026 09:24:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0229C606F6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797326681;
	b=mfFmBfojzeU9k5wwi8owMK5AuRCvIURiA0IO2nORSKTWb7T6KeS7zWo1x99s6BKwZ3zM
	 LUrWcgnyHAn7QXoOrN3dQv2VyGxYNLaujck5kMz3xIQuvxHh0mLl0KBRk0QWWw8EnYw+c
	 P2z4yxErtNUep+fkSsC0rQqBMXTuQaSQn9U1+HCjQ+67UNqEBfBfF0jU0XlhLzAxSzRDt
	 AP1XRgVVzudcAK47Jspm+6/8/3xKQ+sC43PDHOXWOScTSsIvKe66YPIsZdcLaj+ZAAkCz
	 SFlpF38mBlnmzciFDQ3wxHrbQm5nMQDmgy/9f5QozipDfATS5sYIgL5EE1lI9Wp7UGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797326681;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vGSk4sS84XbcWrSz5CqM1ntpC//jDiovwTq0zNEv28o=;
	b=bXuhJDYAveyP9rEpLBX2IkK5VDM835jHKLzs3nCH3hUzUP6NWzvV5KpEVI7yOk4I2cy9
	 RGWGCSkZQCCes8JcbE5JJNnEwvVxlYqw/AZVlNiJLL5cvhVXhtJnEov14/mJKCGAW46iT
	 01l4L9EDB+dRDUobPS7SUmyGUmOkkscr+D/XDoDJzokv8X7W7ZPEqfT42D7fsL8vEH5Bh
	 Wr8yC+54xX4Iz3R4k48bGWVPwr4DD1RrkcuCDVxT3CWnexHE1Fi5Qy4IlO6MeYJ7MJLfh
	 m/4i1zEAXEGSSJtfelNfeM9bdE0CzDDmiR/NzxJuFV8y41+WzyJO5qf7evbXs0KqfJQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797326681;
	bh=vGSk4sS84XbcWrSz5CqM1ntpC//jDiovwTq0zNEv28o=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=0vW+cnwMVawDw9DvOVAThkKt+n3/WIflDto4qYQhapXCCZWFeRODAyJ3805YVShar
	 b/2lEQcuDft0cpzEMttzdb1yyaR//u/oi3A1LW3+9Vxp1wVZ+M6GHrcVtfHKxae5Sr
	 fKP/km7l/RZhAPPdUzmOKXaMS6tzG1XNGzZxgxatsjjp4LcEYB761jU2B2setbM6QN
	 0l7Ss8yOMu8ZfWTFHaXnonDOvbowYGJkuQiJNfX2NQLqbiUlyNtg4N+i8VKawgarNd
	 2oyCNdJR/5HVBENS/UBtuMZxNfotk/xxn0fAciXn9h4U9B+fWGiHsPFLFNSiZcW549
	 GY5km8ioxbLDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0229C606F6;
	Tue, 15 Dec 2026 09:24:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B24911A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:24:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A39704005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:24:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0oFCNNDRuyOg for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:24:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 88A5C40100
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=CGtMG1BV
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 88A5C40100
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:24:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3CE46404F6;
 Tue, 15 Dec 2026 09:24:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8CCE1F01565;
 Tue, 15 Dec 2026 09:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797326675;
 bh=vGSk4sS84XbcWrSz5CqM1ntpC//jDiovwTq0zNEv28o=;
 h=From:Date:Subject:To:Cc;
 b=CGtMG1BVmyUuuxKnuj65yGPbGQjUEPkQCywlso9la629rZfdNKXNLzKayzMsbgUAg
 lHoLgIgRS65o7Z1V5bwdzRv1gut6T+0AvGcO+LuP0VmuJEQnGd4fEH+SHQaL2KJWhI
 2bKTYcVGpMkeOf2unRfsS6u0VubPx4+BDI5oz3EkrOXqJDvXnPzKGoYusKDvOcXUaA
 cvztBE8XxDoa5AIA6vFHSn0iacib1/cKV6mjRgj75gmZbe5nLlkEJcOkPPdSgNxCQs
 bQPGiRwk2Ny5wEgw7pnsIcHah6teIem9Bl+FZ1GqpLEgQCE4EjfFR5+b4eDfGJ47GI
 qeczA2c9xF7Nw==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 15 Dec 2026 09:24:26 +0000
Subject: [PATCH v2] clk: spacemit: k1: Add QSPI clock in SPL phase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-06-k1-qspl-spl-clk-v2-1-64c8f5ebb37e@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CMBBEf4Xs2TXdkoB48j8Mh7YsUCGALTYaw
 r/b4t3DHF4yM28Dz86yh2u2geNgvZ2nCPKUgenV1DHaJjJIIQuSRCgKHAiffhkxxYwDlrpkJYw
 UWkuIw8Vxa9/H6b3+sX/pB5s1PaVGb/06u89hDZR6fwWBkLBpVZ631UVXRtwGdhOP59l1UO/7/
 gWCYE3jxwAAAA==
X-Change-ID: 20261211-06-k1-qspl-spl-clk-7b7ea0c20bb2
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Tom Rini <trini@konsulko.com>, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3725; i=dlan@kernel.org;
 h=from:subject:message-id; bh=+2T8CXD5MZxDrqVwqGBDKyAIKFdR7gc7di3rr+1jKDw=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrIQdNtVex6DD0ORVY6aS56DocnEeZ0lFgxtViR
 8a8TEJtugeJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCayEHTRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+1GnQ/+OhuxVl6o97Y6HhmWVL6FmHnPD+4W6lY/m2PUE1ZAITKSfW5qbe/C8
 2e2QAyBVDvc1+nI+yX/CvBvi39vzWf2XEc3TbEOCeY6iI2x+zCKf99ANNGsAcxLHlNjOs/n+D7k
 mjqgYkvvWqDK41qee9+eHAmXHnyi+866UFlMzs829a6dltSvGRDzZYpDR3kPcq6ejZv+dWmHABD
 8ExebmjbXTC2jwq1/7fs+WHsOqgGenPB76VJngZylvL3KASZ7qCKHLojPNask5AfJh10ycW442C
 r4AlT/dW6A+7Q33GgXIgBnyMT4RXSe47w9o43q/k47ANLANzHMlnYazPx61SAg7FQ8mtopGwu7F
 zZq9wDp0KUidAehOjc94eSLqrybM77RyAvgWFlXwmFD1u9l4kVkl7MXVLYDh4/Suahr1q1+t1v+
 OSMo4d53dZ/0gSeR88NmCuXJoFMKtyPGtDjDgvtPGgJjNqsBrY3D3iMiZvQNMxDUACuoURv/8ad
 Opv9URA3BIVtbPdPQOvj5+iQeyzebPMNZN38n2UqW1If0wX2KsFl0TN1ftY2V9owcBomS5+ToIZ
 NoeygOJCxUfgpsdKq2gT23wHL9pHO2JDzfRbvAuTPz02L06bTrO1fQdZustiygortxyIhfKqh70
 p4yycmJ508g/ugChtuPFTlzTJnrPi8=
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the fsl_qspi driver support optional clock[1] and SpacemiT
clock driver adopt generic CCF callbacks[2], the K1 SoC boards got
a spi failure message in SPL phase:
    Enable system-controller@d4282800 failed
    fsl_qspi spi@d420c000: Failed to enable clocks: -2

The problem is that k1 SoC implement a reduced clock tree for the
SPL phase, which currently has no qspi clock support, while in device
tree level, if a qspi device explicitly request the clock support,
fail to provide it from clock driver will cause a clock failure.

    qspi: spi@d420c000 {
        compatible = "spacemit,k1-qspi";
        clocks = <&syscon_apmu CLK_QSPI_BUS>,
                 <&syscon_apmu CLK_QSPI>;
    }

Above failure message does not really cause real problem on K1 SoC,
due to reasons:
a) fsl_qspi driver ignore the return value and continue to do spi
   probe which will succeed in the end.
b) When trying to boot from SPI NOR flash mode, the clock for QSPI
   is already enabled by BootROM which executed before the SPL phase.
   But, this isn't always guaranteed with other boot mode or even
   other SoC vendor..

Tested-by: Hung-Chun Tseng <alan.tseng.cs@gmail.com> # Milk-V Jupiter
Link: https://patch.msgid.link/20261120-05-fsl-qspi-clock-v1-1-bacea4ebd54b@kernel.org [1]
Link: https://patch.msgid.link/20261124-k1-clk-fix-v1-1-fca6382fdf48@pigmoral.tech [2]
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Want to clarify about "optional clock" for fsl_qspi driver:

As the fsl_qspi itself support several controllers from different
SoC(ASIC IP) vendors, most do not require explicit clock support,
while other may requires (as SpacemiT here), for those do explicitly
requires clock, fail to provide the support in clock driver will
trigger a clock failure. So, for qspi controller which request the
clock support, it would be better to enable explicitly instead of
relying on previous boot stage (e.g BootROM).

P.S, I'd push this fix to 'main' branch as the fsl_qspi optional
clock already went in.
---
Changes in v2:
- No change with code but update commit message
- Drop Fixes tag, use Link as reference instead
- Add Hung's Tested-by
- Link to v1: https://patch.msgid.link/20261211-06-k1-qspl-spl-clk-v1-1-dfa33f98b9c0@kernel.org
---
 drivers/clk/spacemit/clk-k1.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/clk/spacemit/clk-k1.c b/drivers/clk/spacemit/clk-k1.c
index 20b8595aa3c..cdd7d01601b 100644
--- a/drivers/clk/spacemit/clk-k1.c
+++ b/drivers/clk/spacemit/clk-k1.c
@@ -689,6 +689,20 @@ CCU_MUX_DIV_FC_DEFINE(CLK_PMUA_ACLK, pmua_aclk, pmua_aclk, pmua_aclk_parents,
 CCU_GATE_DEFINE(CLK_SDH_AXI, sdh_axi_aclk, sdh_axi_aclk, "pmua_aclk",
 		APMU_SDH0_CLK_RES_CTRL, BIT(3), 0);
 
+static const char * const qspi_parents[] = {
+	"pll1_d6_409p6",
+	"clock-dummy",
+	"pll1_d8_307p2",
+};
+
+CCU_MUX_DIV_GATE_SPLIT_FC_DEFINE(CLK_QSPI, qspi_clk, qspi_clk, qspi_parents,
+				 ARRAY_SIZE(qspi_parents),
+				 APMU_QSPI_CLK_RES_CTRL,
+				 APMU_QSPI_CLK_RES_CTRL, 9, 3, BIT(12), 6, 3,
+				 BIT(4), 0);
+CCU_GATE_DEFINE(CLK_QSPI_BUS, qspi_bus_clk, qspi_bus_clk, "pmua_aclk",
+		APMU_QSPI_CLK_RES_CTRL, BIT(3), 0);
+
 static const char * const sdh01_parents[] = {
 	"pll1_d6_409p6",
 };
@@ -1433,6 +1447,8 @@ static struct clk *k1_ccu_apmu_clks[] = {
 	&sdh_axi_aclk.common.clk,
 	&sdh0_clk.common.clk,
 	&sdh2_clk.common.clk,
+	&qspi_clk.common.clk,
+	&qspi_bus_clk.common.clk,
 };
 #else
 static struct clk *k1_ccu_apmu_clks[] = {

---
base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
change-id: 20261211-06-k1-qspl-spl-clk-7b7ea0c20bb2

Best regards,
--  
Yixun Lan <dlan@kernel.org>

