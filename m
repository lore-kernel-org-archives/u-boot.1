Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A945606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 05:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B0fpSuqg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1y/qRMk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C169E40694;
	Sun, 13 Dec 2026 05:33:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id utpcx45gGtm3; Sun, 13 Dec 2026 05:33:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 556024064C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797140031;
	b=LLlXlqjDvpj22XIVrLmXLzDDGD4VLJ+AzJXlu0sbrdTWNno0uPSaZn6NnK0181d/uS4S
	 5x/ZDnrVOpA7LE6dn7EML8fjOsfZ458dwGeI3Q1471dJPZyaYKUxHEHJjUQE2qxb0uRo/
	 j+N0p0XeEOn5AbBP57J4OknHfghr/lZBkAh7PvlOgdymc9weue8WiP5n7hq8DAJu0CbkL
	 aJYa9YpYmoFrpFLpnhwRCoiFmETejSnBpP4YNGxjeDjkNs5a2LJEwv+uw4umLGxYU9t3H
	 /r/84TW5xk4aouHA7aOT3Q3XIWNfWcPFI05qhLnl5kcMX98gkwBxOBKDQFBSennwytQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797140031;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cEUfiCoDPaneqOt9Dy3xh8RiuLT4CzOfVjbY8dDEwhE=;
	b=l1l7CUWBEW0Hr7bM0GQLal9YdWcpI5KuWO+DH0baMBr4ABG6YJahbQCwKiHV6WyxIihb
	 GblnJbkl9iWC60FJ/H1qoSzi5vyYE2yxLtXYJY0Zwf3tqCfpesWPnIUozxGTIVkgS2o1Q
	 4Z7z0eAwF5VFVoN5ildCrr1rrHguEdBXcZbmbvjKDd4GAVdzPrLHENwKYRcMdtEwavwc8
	 dzF3oIqLTDTIhZq8dePMHY1PkuJI4zt64W1fkno8SJ1vCt9lpDBuxA2ShzEAKiN9gkhKS
	 Q01JtJk6GuS3sb5SEXY42gCPfrQL/WoSwTPjiHLbPBUip6MjE+qgnLncbqyTZKICjVw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797140031;
	bh=cEUfiCoDPaneqOt9Dy3xh8RiuLT4CzOfVjbY8dDEwhE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B0fpSuqgLWIQPIF+YWq0Szt/B9HTCgUwHR85F1siEQUn3bmBcO0rlpS9muLVbNVGU
	 nnhDSeIvgZBmlmIgFpP+ZjyETj5157C+3xDI99KJK+ueGzFAFueEa0CPJnv7nZ6wFe
	 hiCtWU637LjomJ5Ecvub8VsTM3/9eo+9aen+Kok1AL67Rdt6NflTLjhiPjpR53LGM7
	 zaY1O7ui8jGjbY+Xoj3e7O7BSpub7eXsiIVuFBI4zqr70egvpDCpRVb9W1tkLY4rp8
	 iz5DIJTIPGJ5DMZXo6DiHYoYEtLKEb0+gR4wFaZIAYnw3afL7PK6QIBiPhlNHaO5Tm
	 ka2rYD41fbd+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 556024064C;
	Sun, 13 Dec 2026 05:33:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1645F762
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 05:33:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EFE32400CD
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 05:33:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vsgna1RFR1Bz for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 05:33:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 814D240070
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=J1y/qRMk
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 814D240070
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 05:33:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9165D601EC;
 Sun, 13 Dec 2026 05:33:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B54371F00936;
 Sun, 13 Dec 2026 05:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797140025;
 bh=cEUfiCoDPaneqOt9Dy3xh8RiuLT4CzOfVjbY8dDEwhE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=J1y/qRMk9bGVkFvzOn3dSCRUfpjlBw/Yl1WUQroYmUtHOZnvdRW5HHdBigUdeaAxX
 Tqcbvwv8wxmwGdB+f1CDTgRbj7+/rrxudi5ZXVftG+y4R3rk41mcNchrRERuwVGs8z
 0BxdLFW2g1yHzfeiUXR8Q2nzOxrZyufl1EkYHs0KUxbhPF7GAXgbqDFvFrl7GJ+pXP
 nlcUnclSrdqeryQrtZHPp3oVyn5AIH50itvzCt6FOkjy4bewZu1gzMF+3tUf47Cdoz
 MQYNA+78G6ZAIfeu2MtmTGByVnUC9kbPao9Dj6diF7LHF+0zQHOR166n5ZWw/4yBzv
 skrtv1y1YdQmQ==
Date: Sun, 13 Dec 2026 05:33:37 +0000
From: Yixun Lan <dlan@kernel.org>
To: E Shattow <e@freeshell.de>
Cc: Julien Stephan <jstephan@baylibre.com>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Lukasz Majewski <lukma@nabladev.com>,
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>
Subject: Re: [PATCH v3 5/6] riscv: dts: spacemit: k3: add com260/pico-itx UFS
 host controller
Message-ID: <20261213053337-GKA253862@kernel.org>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-5-5623243c47e6@baylibre.com>
 <20261211111231-GKD230918@kernel.org>
 <CAEHHSvZVzubDsWmJKQThS2N03coXKaGDtzGfuxRfpp6=JQUUsA@mail.gmail.com>
 <20261211215628-GKB233071@kernel.org>
 <796b5212-bc8a-4216-9d76-ebfb2739d832@freeshell.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <796b5212-bc8a-4216-9d76-ebfb2739d832@freeshell.de>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi E Shattow, Julien,

On 19:20 Sat 12 Dec     , E Shattow wrote:
> Hi Julien and Yixun,
> 
> On 12/11/26 13:56, Yixun Lan wrote:
> > Hi Julien,
> > 
> > On 14:28 Fri 11 Dec     , Julien Stephan wrote:
> >> Hi Yixun,
> >>
> >>
> >> Le ven. 11 déc. 2026 à 12:12, Yixun Lan <dlan@kernel.org> a écrit :
> >>>
> >>> Hi Julien,
> >>>
> >>> On 11:11 Fri 11 Dec     , Julien Stephan wrote:
> >>>> Adopt [1] "riscv: dts: spacemit: k3: Add UFS support" until it lands in
> >>>> dts/upstream, and enable it on the CoM260 and Pico-ITX boards.
> >>>>
> >>>> Only tested on the Pico-ITX.
> >>>>
> >>>> Link: https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/ [1]
> >>>> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> >>>> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> >>>> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> >>>
> >>> I'd be fine to accept device tree info into U-Boot specific DTSI file,
> >>> we could clean up once it lands into dts/upstream. Although I have some
> >>> minor comments, but with or without fixed, you can add
> >>>
> >>> Reviewed-by: Yixun Lan <dlan@kernel.org>
> >>>
> >>>> ---
> >>>>  arch/riscv/dts/k3-com260-ifx-u-boot.dtsi | 29 +++++++++++++++++++++++++++++
> >>>>  arch/riscv/dts/k3-pico-itx-u-boot.dtsi   | 29 +++++++++++++++++++++++++++++
> >>>>  2 files changed, 58 insertions(+)
> >>>>
> >>>> diff --git a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> >>>> index cce42122a01..a456f367589 100644
> >>>> --- a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> >>>> +++ b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
> >>>> @@ -7,3 +7,32 @@
> >>>>   * riscv: dts: spacemit: k3: use com260 8gb memory configuration
> >>>>   */
> >>>>  / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
> >>>> +
> >>> ..
> >>>> +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
> >>>> + * riscv: dts: spacemit: k3: Add UFS support
> >>>> + */
> >>> I would drop above comment, already mentioned in commit message, quite redundant
> >>>
> >>
> >> I prefer to keep it, to be consistent with the node just above. Anyway, it will
> >> go away when upstream is merged and sync
> > Yes, it will go away, not really a big problem..
> > 
> >>>> +&soc {
> >>>> +     ufshc: ufshc@c0e00000 {
> >>>> +             compatible = "spacemit,k3-ufshc";
> >>>> +             reg = <0x0 0xc0e00000 0x0 0x40000>;
> >>>> +             clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
> >>>> +                      <&syscon_apmu CLK_APMU_UFS_REFCLK>;
> >>>> +             clock-names = "axi", "ref_clk";
> >>>> +             resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
> >>>> +             interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
> >>>> +             lanes-per-direction = <2>;
> >>>> +             operating-points-v2 = <&ufs_opp_table>;
> >>>> +             status = "disabled";
> >>>> +
> >>>> +             ufs_opp_table: opp-table {
> >>>> +                     compatible = "operating-points-v2";
> >>>> +
> >>>> +                     opp-1 {
> >>>> +                             opp-hz = /bits/ 64 <491520000>,
> >>>> +                                      /bits/ 64 <19200000>;
> >>>> +                     };
> >>>> +             };
> >>>> +     };
> >>>> +};
> >>>> +
> >>> ..
> >>>> +&ufshc { status = "okay"; };
> >>> why not merged into original "ufshc@c0e00000" section?
> >>> it's kind of tedious to override in same dts file
> >>
> >> When the original "ufshc@c0e00000" will be merged upstream,
> >> it should be deleted from this file, but we do want to keep the status = "okay"
> >> override. That's the reason why I keep it outside.
> > No worth to keep "status = okay" outside, it will be merged into
> > dts/upstream too, once the sync is done, it will also go away..
> > 
> >>
> >>>
> >>>> diff --git a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> >>>> index 8995d5e137e..7924699b74f 100644
> >>>> --- a/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> >>>> +++ b/arch/riscv/dts/k3-pico-itx-u-boot.dtsi
> >>>> @@ -7,3 +7,32 @@
> >>>>   * riscv: dts: spacemit: k3: use pico-itx 8gb memory configuration
> >>>>   */
> >>>>  / { memory@100000000 { reg = <0x1 0x00000000 0x2 0x00000000>; }; };
> >>>> +
> >>>> +/* https://lore.kernel.org/all/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org/
> >>>> + * riscv: dts: spacemit: k3: Add UFS support
> >>>> + */
> >>>> +&soc {
> >>>> +     ufshc: ufshc@c0e00000 {
> >>>> +             compatible = "spacemit,k3-ufshc";
> >>>> +             reg = <0x0 0xc0e00000 0x0 0x40000>;
> >>>> +             clocks = <&syscon_apmu CLK_APMU_UFS_ACLK>,
> >>>> +                      <&syscon_apmu CLK_APMU_UFS_REFCLK>;
> >>>> +             clock-names = "axi", "ref_clk";
> >>>> +             resets = <&syscon_apmu RESET_APMU_UFS_ACLK>;
> >>>> +             interrupts = <135 IRQ_TYPE_LEVEL_HIGH>;
> >>>> +             lanes-per-direction = <2>;
> >>>> +             operating-points-v2 = <&ufs_opp_table>;
> >>>> +             status = "disabled";
> >>>> +
> >>>> +             ufs_opp_table: opp-table {
> >>>> +                     compatible = "operating-points-v2";
> >>>> +
> >>>> +                     opp-1 {
> >>>> +                             opp-hz = /bits/ 64 <491520000>,
> >>>> +                                      /bits/ 64 <19200000>;
> >>>> +                     };
> >>>> +             };
> >>>> +     };
> >>>> +};
> >>>> +
> >>>> +&ufshc { status = "okay"; };
> >>> There are some duplications, does it work if putting the ufshc node into
> >>> arch/riscv/dts/spacemit-k3-u-boot.dtsi ?
> >>>
> >>
> >> As explained in a reply to E Shattow (v1),  I tried putting the node in
> >> spacemit-k3-u-boot.dtsi with only the status override in the board files, but
> >> it does not build: cmd_dtc in scripts/Makefile.lib appends the automatic board
> >> -u-boot.dtsi first and CONFIG_DEVICE_TREE_INCLUDES after it, so dtc hits &ufshc
> >> before the label is defined.
> >>
> > Indeed, I saw the error too.. One solution or workaround I can think of, to
> > reduce the duplication, simply put the node in spacemit-k3-u-boot.dtsi but
> > configure it with status enabled, you can just drop the line of "status = ..",
> > as no status property means implicitly enabled..
> > 
> >> Having the status override in the board files, seems the correct place
> >> to me IMHO
> >> (and a request from E Shattow).
> >>
> > 
> 
> You are correct in regard to the order is not as what I remembered. The
> way to preserve the order compared to the series proposed to LKML is a
> device tree keyword for "if this does not exist yet" to set status=
> <whatever status is in proposed LKML patch for k3.dtsi; i.e. "disabled">
> to spacemit-k3-u-boot.dtsi and then in each board file set this node
> fully qualified and not as a label reference "status=okay". In the point
> of view with U-Boot build process the per-board dts doesn't know this
> label yet and we don't want any "status=disabled" in the later-processed
> override spacemit-k3-u-boot.dtsi to override the per-board override
> -u-boot.dtsi file(s)' status property.
> 
Right, that's the label sync issue, I wouldn't worry much about it.
Or say, it should be addressed in another independent thread.

> There is an alternative which is to collect testing and such, and then
> wait for a proper cherry-picked commit from devicetree-rebasing. I
>
I'd rather not wait for the cherry-pick, it would just slow down the
developement, and delay release to user. Currently, the DT compatible
is Acked by device tree maintainer, so likely it won't change. Having
U-Boot specific dtsi override (arch/riscv/dts/*.dtsi) will ensure
the DTS continue to work properly even afer dts/upstream synced.

The only downside is we have to put more efforts to take care DT,
to keep it sync with upstream, but that's Ok..

> intend that we can get experience of not having to wait for
> devicetree-rebasing so development turnaround time is faster and less
I agree

> annoying, however, but the U-Boot build process (concerning device tree
> build ordering) is not simple to extend. I consider the external DTS
> compilation series proposed by Vincent Jardin [2] as one possible lever
> that can be useful. The overall issue I see is to gain experience from
> these situations and then to write documentation for the benefit of the
> next person that would like to be guided and provided with examples of
> common situations and the steps for forward progress; of course
> elsewhere as a future topic of documentation referring to what we learn
> here now.
> 
> 2: https://lore.kernel.org/u-boot/20261121120445.3795725-1-vjardin@free.fr/
> 
> I am not sure what will be the schedule of the SpacemiT K3 UFS series in
> Linux, or the dts additions that would follow it.
> 
I've pinged UFS maintainer for inclusion to v7.5, but likely chance is 
low. Anyway, I'd perfer to de-couple these two things..

> The core of my "changes requested" ask is to align with the upstream
> series which has not broadly set "status = okay" for the UFS peripheral
> and it is instead acting on per-board dts enablement. You've
Shouldn't be a problem, as this patch will eventually get away once
sync with dts/upstream. Either Julien's current version or my proposal
should work fine (even with dts/upstream synced).

> acknowledged as much, and so I trust you'll figure out which way to go
> forward with this that the intent in U-Boot matches that of upstream.
> Thanks very much for your patience and attention to that ask from me.
> 
Also, thank you for your knowledge and contribution.

I don't want to be too nitpicking about this patch, Julien, let me know
if you will spin one more version? Let's just move forward.


-- 
Yixun Lan (dlan)
