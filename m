Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3719606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pxUbXsoW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4zgET24
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A3B5F81062;
	Tue, 15 Dec 2026 13:19:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id llr283RXWZnL; Tue, 15 Dec 2026 13:19:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E874A80FF8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340778;
	b=VVRVFdxmtnIRj7SOq6atNuYSaRt0wZy10T2k7YMH91PZBfjn2vC99P7IZEiV/0si1CZ0
	 Txeog2Z2Dw1d+T3/DqD6NXYIVQBh2J/g2naMSRsa4vWjDGVfg5sWDYQbPojo94Kr5ypMn
	 NS4yl50xfUWX7XXLp9ZECrDWsZG7fdSNuQYJh1buzftacrrXwg9/gzMPyDzusMqfbxaHh
	 mj3wenKg9gAvNjdzEjLUrR532SfNh1uksKQTgZPY4roKf9yY5Rl1pfeprtV6IdSsqZE9A
	 1yHXprfLIVy/I0GQPqYQK8NpDJuatTR4PGaL9JSGideB1wJ6WjccnCM2zr5nqwAS4eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Acd/rGH8vQQmZ7QlU3r7qxTU06Ewabm2mriJg0gecKQ=;
	b=gYyNuskt0h/Y1TRyPrqTxvKBevw9+nkfNcNYrLFbGZh0E/nSf7U7X02KY4IdulY32XJM
	 vGZtTZnnt1QKLYA0L0u/UsKeKChtk7GE9IXYSTu8MBddnDZWOh9ULZz1Q5t7LaZMclMfm
	 80RqkZqc8kBA0coXhf1yOHPbcdGIsNmW6WPpXa+8q/mnrBQqAbqZ5DOUD2tKdE1snbscQ
	 T/LQPk237kDZA/WPEfahapMARAD4WXmaI1DDXjDvodvZeQThTnEdCJdWhHTDl5df+LcQm
	 9ggAmAFmnBqH8N0fc22rDIqjTfR1HH1FmsTjBfoGFy2KWSnYH0iL/IFoDr5SgbV9RnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340778;
	bh=Acd/rGH8vQQmZ7QlU3r7qxTU06Ewabm2mriJg0gecKQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pxUbXsoWAozyJCk07wJcnAKLjejnpQTO1QGXw5hyouI+aBBBqkL6eTBXivLr1t9pP
	 U4ckGgtH3Iqke+ZSEhwQL+Ee9T44x1sFsHgI4dK8OTBzisOsWhecID6JKRI8lNYOCP
	 fCj0FqUtPX1DO42bCMoGtDT7q08phy9Jt56rJqG01oLFJAZaAE8AEbQ3j9U8Q1QMh4
	 ZQs8vI6OjmLJc40VOlWyvppPASiAA1mxyM3wTIr9XldZfxRKaPV7oNOTnyev7adHES
	 uZ6tvnMBqveMKPgWwdZBK04uqcTGWHLPNa6pPZbL8Y4FZS7FwbALuTVQmHhsuGOcy4
	 lgTXlywZo4U4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E874A80FF8;
	Tue, 15 Dec 2026 13:19:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 519B4D7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 12:26:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3787960645
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 12:26:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CJg6eVGGF__g for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 12:26:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0CB1D60635
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::122f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122f; helo=mail-dl1-x122f.google.com;
 envelope-from=sycamoremoon376@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=R4zgET24
Received: from mail-dl1-x122f.google.com (mail-dl1-x122f.google.com
 [IPv6:2607:f8b0:4864:20::122f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0CB1D60635
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 12:26:07 +0000 (UTC)
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1b546061d58so1554388c88.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 04:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797337567; x=1797942367;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Acd/rGH8vQQmZ7QlU3r7qxTU06Ewabm2mriJg0gecKQ=;
 b=R4zgET24B6vB2mZGEgMPSKPZvOaJCIDQWBQ9Id1Ieg5MVDGMeaymhvpbFcXXK2SLKP
 jJBA9ojYL5Ej33yKPV8Q0340fqW21zGH1IcOGdvDdHqGLl/a+ZwhVr8gAxQm0D6RhYsg
 5Gniby9hlAU4BxXDoXou3y4YwOiaerS5QTaiZgLJp4YPcubfHyRBerIEXdfT7mZc5suE
 RZaWm21pzRBZ6sERqRe0SL4kYNfRvIQ+jbWGL9uY6SHNklzb8yAAbGxutV6mNE7008Oj
 3UOI/yg4tQBQyIhruIE8/z6v+5JKHI6Wej+CB80j96c1YmYlaP+3NvXXS40D01GDBYnz
 1AOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797337567; x=1797942367;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Acd/rGH8vQQmZ7QlU3r7qxTU06Ewabm2mriJg0gecKQ=;
 b=nlNCa2eFqnVGW3c86UxKTLumVZ1CTXbUBPJ2NanQNwC3cBEw7BMn9FgU5/oILu4n2j
 epTKxxtQZFAkpMjMK17Nz/Wy2kkZGiPfd31g8rIs9jk8lCxieLGBVQ+yGhaAy2TCqE3x
 6ZuBpCKGFL//Ke87Ft+xshYfzG7S5L7Kp1OdOC2mnKKJGBFhEAWUv4tyOWuDF45cHkCm
 9tZyXgGBmRtxYIqFJQ4xKTCT0J05036gJzHFAiGY08uN1Xmy3QuYO/ULQ6YrbnV9ocg7
 HQLVWNpGoCQ2PxrMVshq2Wqa9QGQvfAuPBaTj+E7L+3Pbxt8UfcUggYyOBwgOXfRru6y
 gTNA==
X-Gm-Message-State: AB4q+uE7QK4ifyFThVpHpK+KFIMPxzg2HZE6km3f0pkeSu1ib+fI/hkl
 nx9AZa+j6Og0d9Mm4wBdlNyxbcp8Q3NxWG4Ir6ByW+ar7H1/PGODMgamAb/Bjg5f1kwIngH6PO1
 rTZvWOwUti8Xj9OSIpk5hv6xUBX92Pek=
X-Gm-Gg: AZFdTZe2x+n7mjFyGWy+3UUpTAx7HWREa6C2U/otGS5RjPlohSG4+j+PQABzN4JIumo
 Gh1FtccEeeY7SeacMA8nhvRP30UVyLDxYFoi4ENcUjn/ZPiV0MqSFTOjdZJw1PDwsZFv5nbh1O8
 uBpul0NCPaUqWdlI2qB1kkVG7GNLB0IxusQMjpHjixGU7JKSVq5FDALlByUwb1YbB93n+RT4pDx
 AbcleJuc/aLVVv0lacGIaarSeScWbDSWqa2nlJkvNFZe0SIKdTiwg3f9oPGYENGi4X0q2aCgY/K
 fZA85jJyCP4kAqbgY1Ux4KdDwy1AujWHWctx/efNiftL25zhLW3g5VPELRR4QQ1ORJLjL/YKgeu
 vFw5N38z7xLTAFR1FMjke/bL5RWtf8hM+vMbIgyCOXSZvXrR2VOBwUvn78uWZYnsTclHGMdJzEx
 6S9Q==
X-Received: by 2002:a05:7022:b18d:20b0:1b7:7637:2500 with SMTP id
 a92af1059eb24-1b7763727bemr4591489c88.13.1797337566504; Tue, 15 Dec 2026
 04:26:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-b4-k1-emac-v4-0-3df1a62ad0bb@gmail.com>
 <20261129-b4-k1-emac-v4-1-3df1a62ad0bb@gmail.com> <ax694sJD5OCoikWd@pie>
 <5867cd6c-8e8c-4dd2-bb7e-18b3da0b0e1f@gmail.com> <ayBOwZNBOIJhDL0p@pie>
In-Reply-To: <ayBOwZNBOIJhDL0p@pie>
From: Zixian Zeng <sycamoremoon376@gmail.com>
Date: Tue, 15 Dec 2026 20:25:55 +0800
X-Gm-Features: Aa3M54rqrLCADqDG4adgL8f-liwcg7vHZRf7gAyoTj-7X49PmTxbbQaAnjsix_0
Message-ID: <CAKyUbwW02-4crd12j5Rahs2y9jkSnBNVXNWx35qe-djJ6jbBtg@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] net: spacemit: k1: add Ethernet MAC driver
To: Yao Zi <me@ziyao.cc>
Cc: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, Huan Zhou <pericycle.cc@gmail.com>,
 Guodong Xu <guodong.xu@riscstar.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>, 
 David Lechner <dlechner@baylibre.com>, Raymond Mao <raymond.mao@riscstar.com>, 
 Eric Chung <eric.chung@riscstar.com>, Yixun Lan <dlan@kernel.org>, 
 James Hilliard <james.hilliard1@gmail.com>, Guodong Xu <guodong@riscstar.com>, 
 E Shattow <e@freeshell.de>, Dave Klotz <DaveWK225@protonmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yao Zi,

On Tue, Dec 15, 2026 at 4:17=E2=80=AFAM Yao Zi <me@ziyao.cc> wrote:
>
> On Mon, Dec 14, 2026 at 01:47:54PM +0800, Zixian Zeng wrote:
> > On 2026/12/13 23:46, Yao Zi wrote:
> > > On Sun, Nov 29, 2026 at 02:14:02PM +0800, Zixian Zeng wrote:
> > > > Add Ethernet MAC driver support for the SpacemiT K1 SoC. The driver
> > > > supports RGMII and RMII interfaces, synchronous transmission, and e=
xposes
> > > > the integrated MDIO controller through the MDIO uclass.
> > > >
> > > > The register definitions, descriptor layout, MDIO protocol, RGMII d=
elay
> > > > line handling and hardware initialisation sequences are derived fro=
m the
> > > > mainline Linux commit bfec6d7f2001 (net: spacemit: Add K1 Ethernet =
MAC).
> > > >
> > > > Link: https://lore.kernel.org/all/20250914-net-k1-emac-v12-0-65b31b=
398f44@iscas.ac.cn/
> > > > Tested-by: Dave Klotz <DaveWK225@protonmail.com>
> > > > Tested-by: Yixun Lan <dlan@kernel.org> # MusePi Pro
> > > > Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
> > > > ---
> > > >   drivers/net/Kconfig            |   1 +
> > > >   drivers/net/Makefile           |   1 +
> > > >   drivers/net/spacemit/Kconfig   |  14 +
> > > >   drivers/net/spacemit/Makefile  |   3 +
> > > >   drivers/net/spacemit/k1_emac.c | 920 ++++++++++++++++++++++++++++=
+++++++++++++
> > > >   5 files changed, 939 insertions(+)
>
> [...]
>
> > > > +static int k1_emac_send(struct udevice *dev, void *packet, int len=
gth)
> > > > +{
> > > > + struct k1_emac_priv *priv =3D dev_get_priv(dev);
> > > > + unsigned int index =3D priv->tx_index;
> > > > + struct k1_emac_desc *desc =3D &priv->tx_desc[index];
> > > > + u8 *buffer =3D k1_tx_buf_at(priv, index);
> > > > + unsigned int retry;
> > > > +
> > > > + if (length <=3D 0 || length > K1_DMA_BUF_SIZE)
> > > > +         return -EMSGSIZE;
> > > > +
> > > > + k1_desc_invalidate(desc);
> > > > + if (desc->status & K1_TX_DESC_OWN)
> > > > +         return -EBUSY;
> > > > +
> > > > + memcpy(buffer, packet, length);
> > > > + flush_dcache_range((ulong)buffer,
> > > > +                    ALIGN((ulong)buffer + length, ARCH_DMA_MINALIG=
N));
> > > > +
> > > > + /* Clear stale state before handing the descriptor to DMA. */
> > > > + writel(K1_DMA_STATUS_TX_DESC_UNAVAILABLE, priv->base + K1_DMA_STA=
TUS);
> > > > + /* Complete the W1C write before asking the DMA engine to resume.=
 */
> > > > + readl(priv->base + K1_DMA_STATUS);
> > >
> > > Why? It seems totally correct if it completes after we prepare the
> > > descriptor, and it's already ordered before the write to TX_POLL_DEMA=
ND.
> > >
> >
> > True. I agree to drop the readl(), since the following writel() called =
__iowmb().
> >
> > > > + desc->buffer_addr1 =3D priv->tx_buf_dma[index];
> > > > + desc->buffer_addr2 =3D 0;
> > > > + desc->control =3D FIELD_PREP(K1_TX_DESC_BUFFER_SIZE, length) |
> > > > +                 K1_TX_DESC_FIRST | K1_TX_DESC_LAST;
> > > > + if (index =3D=3D K1_TX_DESC_COUNT - 1)
> > > > +         desc->control |=3D K1_TX_DESC_END_RING;
> > > > + desc->status =3D K1_TX_DESC_OWN;
> > > > + k1_desc_flush(desc);
> > > > + writel(1, priv->base + K1_DMA_TX_POLL_DEMAND);
> > > > +
> > > > + for (retry =3D 0; retry < K1_TX_TIMEOUT_MS * USEC_PER_MSEC / 10; =
retry++) {
> > > > +         k1_desc_invalidate(desc);
> > > > +         /*
> > > > +          * OWN is cleared before transmission finishes. Descripto=
r
> > > > +          * unavailable is raised after DMA completes the packet a=
nd moves
> > > > +          * to the next CPU-owned descriptor.
> > > > +          */
> > >
> > > It sounds that it's redundant to poll against desc->status, right?
> > >
> >
> > You're right. OWN it is logically implied by TX_DESC_UNAVAILABLE.
> > But it has another usage, when the descriptor is still engine-owned,
> > the polling loop does not issue an MMIO read because of short-circuit.
> > But it introduced the k1_desc_invalidate(desc) operation, hard to say
> > if this better for performance. Happy to drop it.
>
> I don't think the difference between an MMIO and and a normal memory
> read matters here. It's the MAC doing the sending work, and it takes at
> least 400ns to send 0.5KiB data over GbE network, which is already a lot
> of cycles.
>

 Okay, thanks for the explanation.

> > > > +         if (!(desc->status & K1_TX_DESC_OWN) &&
> > > > +             (readl(priv->base + K1_DMA_STATUS) &
> > > > +              K1_DMA_STATUS_TX_DESC_UNAVAILABLE)) {
> > > > +                 priv->tx_index =3D (index + 1) % K1_TX_DESC_COUNT=
;
> > > > +                 return 0;
> > > > +         }
> > > > +         udelay(10);
> > > > + }
> > > > +
> > > > + dev_err(dev, "transmit timed out (DMA status %#x)\n",
> > > > +         readl(priv->base + K1_DMA_STATUS));
> > > > + return -ETIMEDOUT;
> > > > +}
> > >
> > > [...]
> > >
> > > > +static int k1_emac_mdio_read(struct udevice *mdio_dev, int addr, i=
nt devad,
> > > > +                      int reg)
> > > > +{
> > > > + struct k1_emac_priv *priv =3D dev_get_priv(mdio_dev->parent);
> > > > + u32 command;
> > > > + int ret;
> > > > +
> > > > + if (devad !=3D MDIO_DEVAD_NONE)
> > > > +         return -EOPNOTSUPP;
> > > > +
> > > > + command =3D FIELD_PREP(K1_MAC_MDIO_PHY_ADDR, addr) |
> > > > +           FIELD_PREP(K1_MAC_MDIO_REG_ADDR, reg) |
> > > > +           K1_MAC_MDIO_READ | K1_MAC_MDIO_START;
> > > > + writel(0, priv->base + K1_MAC_MDIO_DATA);
> > >
> > > Won't this register be cleared by the MAC later after completion of t=
he
> > > read? Is it really necessary to clear it explicitly?
> > >
> >
> > It is a carry-over from the Linux driver with no documented reason.
> > The MAC latches MDIO_DATA when the transaction completes and we only re=
ad it
> > after START has cleared, so the pre-clear is not needed for correctness=
.
> > Passed mii command test, I'll drop it.
>
> Please confirm it with the vendor if possible, thanks.
>

Okay, I will confirm it.

> > > > + writel(command, priv->base + K1_MAC_MDIO_CONTROL);
> > > > +
> > > > + ret =3D k1_emac_mdio_wait(priv);
> > > > + if (ret)
> > > > +         return ret;
> > > > +
> > > > + return readl(priv->base + K1_MAC_MDIO_DATA) & 0xffff;
> > > > +}
> > > > +
> > > > +static int k1_emac_mdio_write(struct udevice *mdio_dev, int addr, =
int devad,
> > > > +                       int reg, u16 value)
> > > > +{
> > > > + struct k1_emac_priv *priv =3D dev_get_priv(mdio_dev->parent);
> > > > + u32 command;
> > > > +
> > > > + if (devad !=3D MDIO_DEVAD_NONE)
> > > > +         return -EOPNOTSUPP;
> > > > +
> > > > + writel(value, priv->base + K1_MAC_MDIO_DATA);
> > > > + command =3D FIELD_PREP(K1_MAC_MDIO_PHY_ADDR, addr) |
> > > > +           FIELD_PREP(K1_MAC_MDIO_REG_ADDR, reg) |
> > > > +           K1_MAC_MDIO_START;
> > > > + writel(command, priv->base + K1_MAC_MDIO_CONTROL);
> > > > +
> > > > + return k1_emac_mdio_wait(priv);
> > > > +}
> > >
> > > For MDIO stuff, I noticed there's a "MAC MDIO Clock Division Control
> > > Register" in the TRM, but it isn't configured in this driver. Why?
> > >
> >
> > Uhh, It's carry-over from the Linux driver too: k1_emac.h defines
> > MAC_MDIO_CLK_DIV but never writes it, so both rely on the reset default=
.
> > Should I program it explicitly?
>
> If the reset default doesn't always generate a conforming MDIO clock,
> yes.
>

Understand, I will add this part in the next revision.

> > > > +static const struct mdio_ops k1_emac_mdio_ops =3D {
> > > > + .read =3D k1_emac_mdio_read,
> > > > + .write =3D k1_emac_mdio_write,
> > > > +};
> > > > +
> > > > +U_BOOT_DRIVER(k1_emac_mdio) =3D {
> > > > + .name =3D "spacemit_k1_emac_mdio",
> > > > + .id =3D UCLASS_MDIO,
> > > > + .ops =3D &k1_emac_mdio_ops,
> > > > +};
> > >
> > > [...]
> > >
> >
> > Best regards,
> > Zixian
> >
>
> --
> Thanks,
> Yao Zi
>
> Meow-mrrp-mrow, I'm a cat.

Best regards,
Zixian
