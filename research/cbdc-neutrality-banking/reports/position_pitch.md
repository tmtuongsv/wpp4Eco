# Research Pitch: CBDC, Bank Heterogeneity, and Credit Supply

## 1. Research Question
**Does the introduction of a retail CBDC lead to bank disintermediation, and how does this effect vary across bank sizes (large vs. small/regional banks)?**

## 2. The Micro-Gap
Existing literature (e.g., Fernández-Villaverde et al., 2024; Niepelt, 2024) focuses on the "Equivalence Result" or aggregate disintermediation in a homogenous banking sector. This abstracts from the real-world friction of **bank heterogeneity**. Large banks have diversified funding and "Too Big to Fail" (TBTF) credibility, whereas small regional banks rely heavily on retail deposits. No empirical study has yet used staggered pilot rollouts to identify the **differential impact** on bank types, which is critical for central banks designing holding limits and tiering systems.

## 3. Contribution
- **Empirical Validation:** Provides the first empirical test of the theoretical disintermediation channel using real-world CBDC pilot data (e-CNY/Digital Rupee).
- **Heterogeneity Mapping:** Identifies which bank types are "fragile" to CBDC adoption, moving beyond aggregate macro effects.
- **Policy Relevance:** Informs the design of CBDC technical features (e.g., non-interest bearing status, individual limits) to prevent financial instability in the regional banking sector.

## 4. Identification Strategy
We use a **Staggered Difference-in-Differences (DiD)** approach with a **Triple-Interaction (DDD)** component:
- **Treatment Group:** Banks operating in cities where the CBDC pilot was launched (staggered across time).
- **Control Group:** Similar banks in cities without the pilot.
- **Heterogeneity dimension:** Interacting the treatment effect with a dummy for `Small_Bank` (defined by assets or tier).

**The Equation:**
$$Y_{i,c,t} = \alpha + \beta (Pilot\_City_c \times Post_t \times Small\_Bank_i) + \gamma X_{i,t} + \theta_c + \delta_t + \epsilon_{i,c,t}$$
*Where Y is Deposit Growth or Credit Supply; $\theta_c$ and $\delta_t$ are city and time fixed effects.*

## 5. Potential Targets
- **Target Journals:** Journal of Monetary Economics (JME), Journal of Finance (JF), or Journal of Financial Intermediation (JFI).
- **JEL Codes:** E42, E58, G21.

## 6. Required Data
- **Pilot Timelines:** Official announcements of e-CNY pilot expansion phases.
- **Bank Data:** Quarterly balance sheet data for commercial, joint-stock, and rural banks (Wind Database / Bankscope).
- **Controls:** City-level GDP, population, and regional financial development index.
